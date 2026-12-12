import 'package:flutter_test/flutter_test.dart';
import 'package:staff_app_by_staff_khata/services/face_recognition_service.dart';

void main() {
  test('same face signature passes threshold and distance check', () {
    const enrolled = [0.30, 0.30, 0.25, 0.28, 0.28, 0.35, 0.42, 0.38, 0.32, 0.32];
    const samePerson = [0.31, 0.30, 0.25, 0.27, 0.28, 0.35, 0.41, 0.38, 0.33, 0.32];

    final score = FaceRecognitionService.cosineSimilarity(enrolled, samePerson);
    final dist = FaceRecognitionService.l2Distance(enrolled, samePerson);

    expect(score, greaterThanOrEqualTo(FaceRecognitionService.matchThreshold));
    expect(dist, lessThanOrEqualTo(FaceRecognitionService.maxL2Distance));
  });

  test('different face signature fails distance check', () {
    const personA = [0.30, 0.30, 0.25, 0.28, 0.28, 0.35, 0.42, 0.38, 0.32, 0.32];
    const personB = [0.42, 0.41, 0.35, 0.20, 0.20, 0.28, 0.29, 0.26, 0.40, 0.40];

    final dist = FaceRecognitionService.l2Distance(personA, personB);
    expect(dist, greaterThan(FaceRecognitionService.maxL2Distance));
  });

  test('check-out without prior check-in face is rejected', () {
    final service = FaceRecognitionService();
    addTearDown(service.dispose);

    final result = service.simulateDemoVerification(
      enrolledSignature: null,
      isCheckIn: false,
    );

    expect(result.verified, isFalse);
    expect(result.message, contains('Check-out is not allowed'));
  });
}
