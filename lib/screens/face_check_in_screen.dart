import 'package:camera/camera.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import '../providers/staff_app_provider.dart';
import '../services/face_recognition_service.dart';
import '../services/location_service.dart';
import '../theme/app_colors.dart';

typedef FaceCheckInOutcome = ({
  String remarks,
  FaceVerificationResult faceResult,
  StaffLocationData? location,
});

class FaceCheckInScreen extends ConsumerStatefulWidget {
  final bool isCheckIn;

  const FaceCheckInScreen({
    super.key,
    required this.isCheckIn,
  });

  @override
  ConsumerState<FaceCheckInScreen> createState() => _FaceCheckInScreenState();
}

class _FaceCheckInScreenState extends ConsumerState<FaceCheckInScreen> {
  final TextEditingController _remarksController = TextEditingController();
  CameraController? _cameraController;
  List<double>? _enrolledSignature;
  bool _isInitializing = true;
  bool _isProcessing = false;
  String? _cameraError;
  FaceVerificationResult? _lastResult;
  StaffLocationData? _location;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      final locService = ref.read(locationServiceProvider);
      _location = LocationService.isLocationSupported
          ? await locService.getCurrentLocation()
          : locService.simulateDemoLocation();

      _enrolledSignature = await ref
          .read(staffAppProvider.notifier)
          .loadEnrolledFaceSignature();

      if (!widget.isCheckIn && _enrolledSignature == null) {
        if (mounted) {
          setState(() {
            _isInitializing = false;
            _lastResult = const FaceVerificationResult(
              verified: false,
              message:
                  'No check-in face record found. Check-out is not allowed until you check in with your face.',
            );
          });
        }
        return;
      }

      if (!FaceRecognitionService.isCameraSupported) {
        if (mounted) {
          setState(() {
            _isInitializing = false;
            _cameraError =
                'Live camera preview is supported on Android and iOS devices.';
          });
        }
        return;
      }

      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        if (mounted) {
          setState(() {
            _isInitializing = false;
            _cameraError = 'No camera found on this device.';
          });
        }
        return;
      }

      final front = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );
      final controller = CameraController(
        front,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() {
        _cameraController = controller;
        _isInitializing = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isInitializing = false;
        _cameraError = 'Could not initialize camera: $e';
      });
    }
  }

  @override
  void dispose() {
    _remarksController.dispose();
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _captureAndVerify() async {
    final controller = _cameraController;
    if (controller == null || !controller.value.isInitialized || _isProcessing) {
      return;
    }
    setState(() {
      _isProcessing = true;
      _lastResult = null;
    });

    try {
      final file = await controller.takePicture();
      final result =
          await ref.read(faceRecognitionServiceProvider).verifyImageFile(
                file.path,
                enrolledSignature: _enrolledSignature,
                isCheckIn: widget.isCheckIn,
              );
      if (!mounted) return;
      setState(() {
        _lastResult = result;
        _isProcessing = false;
      });
      if (!result.verified) {
        _showVerificationError(result.message);
      }
    } catch (e) {
      if (!mounted) return;
      final msg = 'Face scan failed: $e';
      setState(() {
        _isProcessing = false;
        _lastResult = FaceVerificationResult(
          verified: false,
          message: msg,
        );
      });
      _showVerificationError(msg);
    }
  }

  void _simulateVerification() {
    final result =
        ref.read(faceRecognitionServiceProvider).simulateDemoVerification(
              enrolledSignature: _enrolledSignature,
              isCheckIn: widget.isCheckIn,
            );
    setState(() => _lastResult = result);
    if (!result.verified) {
      _showVerificationError(result.message);
    }
  }

  void _showVerificationError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.absent,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final actionLabel = widget.isCheckIn ? 'Check-In' : 'Check-Out';
    final isVerified = _lastResult?.verified ?? false;
    final canScanForAction = widget.isCheckIn || _enrolledSignature != null;

    return Scaffold(
      appBar: AppBar(
        title: Text('Face Recognition $actionLabel'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.face_retouching_natural_rounded,
                    color: AppColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    _enrolledSignature == null
                        ? 'First-time Face Enrollment: capture a clear selfie to enroll and $actionLabel.'
                        : 'Align your face inside the frame to verify and $actionLabel.',
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (_isInitializing)
            const SizedBox(
              height: 260,
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_cameraController != null &&
              _cameraController!.value.isInitialized)
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: 300,
                  width: 260,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CameraPreview(_cameraController!),
                      IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: isVerified
                                  ? AppColors.present
                                  : Colors.white.withValues(alpha: 0.75),
                              width: 3,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Icon(Icons.videocam_off_outlined,
                        size: 40, color: Colors.grey),
                    const SizedBox(height: 8),
                    Text(
                      _cameraError ?? 'Camera unavailable.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: (_cameraController != null &&
                        _cameraController!.value.isInitialized)
                    ? ElevatedButton.icon(
                        onPressed: (_isProcessing || !canScanForAction)
                            ? null
                            : _captureAndVerify,
                        icon: _isProcessing
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.camera_alt_rounded),
                        label: Text(
                          _isProcessing ? 'Verifying...' : 'Verify Face',
                        ),
                      )
                    : OutlinedButton.icon(
                        onPressed:
                            canScanForAction ? _simulateVerification : null,
                        icon: const Icon(Icons.science_outlined),
                        label: const Text('Simulate Face Scan (Demo)'),
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: isVerified
                      ? () => Navigator.pop<FaceCheckInOutcome>(
                            context,
                            (
                              remarks: _remarksController.text.trim(),
                              faceResult: _lastResult!,
                              location: _location,
                            ),
                          )
                      : null,
                  child: Text(
                    widget.isCheckIn ? 'Check In Now' : 'Check Out Now',
                  ),
                ),
              ),
            ],
          ),
          if (_lastResult != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isVerified
                    ? AppColors.presentLight
                    : AppColors.absentLight,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: (isVerified ? AppColors.present : AppColors.absent)
                      .withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isVerified ? Icons.verified_rounded : Icons.error_outline,
                    color: isVerified ? AppColors.present : AppColors.absent,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _lastResult!.message,
                      style: TextStyle(
                        color:
                            isVerified ? AppColors.present : AppColors.absent,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(
                  _location != null
                      ? Icons.location_on_rounded
                      : Icons.location_searching_rounded,
                  size: 18,
                  color: _location != null
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _location != null
                        ? 'Location: ${_location!.displayLocation}'
                            '${_location!.accuracyMeters != null ? " (±${_location!.accuracyMeters!.toStringAsFixed(0)}m)" : ""}'
                        : 'Location unavailable (GPS permission needed on device)',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _remarksController,
            decoration: const InputDecoration(
              labelText: 'Remarks (Optional)',
              hintText: 'e.g. On-site shift start',
            ),
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
