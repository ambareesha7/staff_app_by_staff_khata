import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceVerificationResult {
  final bool verified;
  final bool isNewEnrollment;
  final double matchScore;
  final String? imageBase64;
  final List<double>? signature;
  final String message;

  const FaceVerificationResult({
    required this.verified,
    this.isNewEnrollment = false,
    this.matchScore = 0.0,
    this.imageBase64,
    this.signature,
    required this.message,
  });
}

class FaceRecognitionService {
  static const double matchThreshold = 0.96;
  static const double maxL2Distance = 0.10;

  FaceDetector? _detector;

  FaceDetector get _faceDetector => _detector ??= FaceDetector(
        options: FaceDetectorOptions(
          enableLandmarks: true,
          enableClassification: true,
          performanceMode: FaceDetectorMode.accurate,
        ),
      );

  static bool get isCameraSupported => Platform.isAndroid || Platform.isIOS;

  Future<FaceVerificationResult> verifyImageFile(
    String imagePath, {
    List<double>? enrolledSignature,
    bool isCheckIn = true,
  }) async {
    if (!isCheckIn && enrolledSignature == null) {
      return const FaceVerificationResult(
        verified: false,
        message:
            'No check-in face record found. Check-out is not allowed without a matching check-in face.',
      );
    }

    final inputImage = InputImage.fromFilePath(imagePath);
    final faces = await _faceDetector.processImage(inputImage);

    if (faces.isEmpty) {
      return const FaceVerificationResult(
        verified: false,
        message: 'No face detected. Position your face clearly in the frame.',
      );
    }
    if (faces.length > 1) {
      return const FaceVerificationResult(
        verified: false,
        message: 'Multiple faces detected. Only one person should be in frame.',
      );
    }

    final face = faces.first;
    final leftEyeOpen = face.leftEyeOpenProbability;
    final rightEyeOpen = face.rightEyeOpenProbability;
    if ((leftEyeOpen != null && leftEyeOpen < 0.2) ||
        (rightEyeOpen != null && rightEyeOpen < 0.2)) {
      return const FaceVerificationResult(
        verified: false,
        message: 'Please keep both eyes open for liveness verification.',
      );
    }

    final signature = extractSignatureFromFace(face);
    if (signature == null) {
      return const FaceVerificationResult(
        verified: false,
        message:
            'Could not read facial landmarks. Ensure even front lighting.',
      );
    }

    final bytes = await File(imagePath).readAsBytes();
    final imageBase64 = base64Encode(bytes);

    if (enrolledSignature == null) {
      return FaceVerificationResult(
        verified: true,
        isNewEnrollment: true,
        matchScore: 1.0,
        imageBase64: imageBase64,
        signature: signature,
        message: 'Face enrolled & verified!',
      );
    }

    final score = cosineSimilarity(enrolledSignature, signature);
    final distance = l2Distance(enrolledSignature, signature);
    if (score >= matchThreshold && distance <= maxL2Distance) {
      return FaceVerificationResult(
        verified: true,
        isNewEnrollment: false,
        matchScore: score,
        imageBase64: imageBase64,
        signature: signature,
        message:
            'Face verified (${(score * 100).toStringAsFixed(0)}% match).',
      );
    }

    return FaceVerificationResult(
      verified: false,
      isNewEnrollment: false,
      matchScore: score,
      message: isCheckIn
          ? 'Face did not match enrolled profile (${(score * 100).toStringAsFixed(0)}%).'
          : 'Face mismatch! Check-out face does not match the face used at check-in (${(score * 100).toStringAsFixed(0)}%). Check-out is not allowed.',
    );
  }

  FaceVerificationResult simulateDemoVerification({
    List<double>? enrolledSignature,
    bool isCheckIn = true,
  }) {
    if (!isCheckIn && enrolledSignature == null) {
      return const FaceVerificationResult(
        verified: false,
        message:
            'No check-in face record found. Check-out is not allowed without a matching check-in face.',
      );
    }
    final sig = enrolledSignature ??
        const [0.5, 0.5, 0.45, 0.45, 0.72, 0.72, 0.85, 0.65, 0.65];
    return FaceVerificationResult(
      verified: true,
      isNewEnrollment: enrolledSignature == null,
      matchScore: 0.99,
      signature: sig,
      message: enrolledSignature == null
          ? 'Demo face enrolled & verified!'
          : 'Demo face verified (99% match).',
    );
  }

  /// Extracts a scale-invariant geometric signature from ML Kit facial landmarks.
  static List<double>? extractSignatureFromFace(Face face) {
    final leftEye = face.landmarks[FaceLandmarkType.leftEye]?.position;
    final rightEye = face.landmarks[FaceLandmarkType.rightEye]?.position;
    final noseBase = face.landmarks[FaceLandmarkType.noseBase]?.position;
    final leftMouth = face.landmarks[FaceLandmarkType.leftMouth]?.position;
    final rightMouth = face.landmarks[FaceLandmarkType.rightMouth]?.position;
    final bottomMouth = face.landmarks[FaceLandmarkType.bottomMouth]?.position;

    if (leftEye == null ||
        rightEye == null ||
        noseBase == null ||
        leftMouth == null ||
        rightMouth == null ||
        bottomMouth == null) {
      return null;
    }

    final eyeDist = _dist(leftEye, rightEye);
    if (eyeDist < 10) return null;

    final eyeCenter = math.Point<double>(
      (leftEye.x + rightEye.x) / 2.0,
      (leftEye.y + rightEye.y) / 2.0,
    );
    final leftCheek = face.landmarks[FaceLandmarkType.leftCheek]?.position;
    final rightCheek = face.landmarks[FaceLandmarkType.rightCheek]?.position;

    final raw = <double>[
      _distPt(leftEye, noseBase) / eyeDist,
      _distPt(rightEye, noseBase) / eyeDist,
      _distPt(eyeCenter, noseBase) / eyeDist,
      _distPt(noseBase, leftMouth) / eyeDist,
      _distPt(noseBase, rightMouth) / eyeDist,
      _distPt(noseBase, bottomMouth) / eyeDist,
      _distPt(leftMouth, rightMouth) / eyeDist,
      _distPt(eyeCenter, bottomMouth) / eyeDist,
      leftCheek != null ? _distPt(leftCheek, noseBase) / eyeDist : 0.65,
      rightCheek != null ? _distPt(rightCheek, noseBase) / eyeDist : 0.65,
    ];

    final norm = math.sqrt(raw.fold<double>(0.0, (s, v) => s + v * v));
    if (norm == 0) return null;
    return raw.map((v) => v / norm).toList();
  }

  static double cosineSimilarity(List<double> a, List<double> b) {
    if (a.length != b.length || a.isEmpty) return 0.0;
    var dot = 0.0;
    var normA = 0.0;
    var normB = 0.0;
    for (var i = 0; i < a.length; i++) {
      dot += a[i] * b[i];
      normA += a[i] * a[i];
      normB += b[i] * b[i];
    }
    final denom = math.sqrt(normA) * math.sqrt(normB);
    if (denom == 0) return 0.0;
    return (dot / denom).clamp(0.0, 1.0);
  }

  static double l2Distance(List<double> a, List<double> b) {
    if (a.length != b.length || a.isEmpty) return double.infinity;
    var sum = 0.0;
    for (var i = 0; i < a.length; i++) {
      final diff = a[i] - b[i];
      sum += diff * diff;
    }
    return math.sqrt(sum);
  }

  static double _dist(math.Point<int> a, math.Point<int> b) {
    final dx = (a.x - b.x).toDouble();
    final dy = (a.y - b.y).toDouble();
    return math.sqrt(dx * dx + dy * dy);
  }

  static double _distPt(math.Point<num> a, math.Point<num> b) {
    final dx = (a.x - b.x).toDouble();
    final dy = (a.y - b.y).toDouble();
    return math.sqrt(dx * dx + dy * dy);
  }

  void dispose() {
    _detector?.close();
    _detector = null;
  }
}

final faceRecognitionServiceProvider = Provider<FaceRecognitionService>((ref) {
  final service = FaceRecognitionService();
  ref.onDispose(service.dispose);
  return service;
});
