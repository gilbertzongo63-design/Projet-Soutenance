import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/prediction_result.dart';
import '../../../shared/state/app_scope.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final ImagePicker _imagePicker = ImagePicker();

  bool _isAnalyzing = false;
  bool _flashEnabled = false;
  CameraDevice _cameraDevice = CameraDevice.rear;
  String? _errorMessage;
  PredictionResult? _lastPrediction;
  String? _selectedFileName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF151515),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  _RoundGlassButton(
                    icon: Icons.close,
                    onPressed: () => Navigator.of(context).pushReplacementNamed(AppRoutes.home),
                  ),
                  const Expanded(
                    child: Text(
                      'EcoRecycle AI',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  _RoundGlassButton(
                    icon: Icons.help_outline,
                    onPressed: _showScannerHelp,
                  ),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 900;
                  final contentWidth = isWide ? 560.0 : 420.0;

                  return Stack(
                    children: [
                      const Positioned.fill(child: _ScannerBackground()),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.18),
                                Colors.transparent,
                                Colors.black.withValues(alpha: 0.28),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(24, 20, 24, 160),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: contentWidth),
                            child: Column(
                              children: [
                                _ScannerFrame(fileName: _selectedFileName),
                                const SizedBox(height: 28),
                                _AnalysisStatusPill(
                                  isAnalyzing: _isAnalyzing,
                                  errorMessage: _errorMessage,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _lastPrediction == null
                                      ? "Choisissez une image ou prenez une photo pour lancer l'analyse"
                                      : 'Dernier resultat: ${_lastPrediction!.itemName}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Wrap(
                                    spacing: 12,
                                    runSpacing: 12,
                                    children: [
                                      _FloatingActionButton(
                                        icon: _flashEnabled
                                            ? Icons.flashlight_on
                                            : Icons.flashlight_off,
                                        onTap: _toggleFlash,
                                      ),
                                      _FloatingActionButton(
                                        icon: Icons.photo_library_outlined,
                                        onTap: _isAnalyzing ? null : _pickAndPredictImage,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 18),
                                _DetectionCard(
                                  prediction: _lastPrediction,
                                  isAnalyzing: _isAnalyzing,
                                  selectedFileName: _selectedFileName,
                                  onRecycle: _isAnalyzing ? null : _captureAndPredictImage,
                                ),
                                const SizedBox(height: 28),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    _RoundGlassButton(
                                      icon: Icons.image_outlined,
                                      onPressed: _isAnalyzing ? null : _pickAndPredictImage,
                                    ),
                                    GestureDetector(
                                      onTap: _isAnalyzing ? null : _captureAndPredictImage,
                                      child: Container(
                                        width: 112,
                                        height: 112,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: AppColors.primary,
                                            width: 8,
                                          ),
                                          color: Colors.white,
                                          boxShadow: const [
                                            BoxShadow(
                                              color: Color(0x551F5F2C),
                                              blurRadius: 24,
                                              offset: Offset(0, 10),
                                            ),
                                          ],
                                        ),
                                        child: Center(
                                          child: _isAnalyzing
                                              ? const SizedBox(
                                                  width: 34,
                                                  height: 34,
                                                  child: CircularProgressIndicator(
                                                    strokeWidth: 3,
                                                    color: AppColors.primary,
                                                  ),
                                                )
                                              : const Icon(
                                                  Icons.camera_alt_outlined,
                                                  size: 48,
                                                  color: AppColors.primary,
                                                ),
                                        ),
                                      ),
                                    ),
                                    _RoundGlassButton(
                                      icon: _cameraDevice == CameraDevice.rear
                                          ? Icons.flip_camera_android_outlined
                                          : Icons.camera_front_outlined,
                                      onPressed: _isAnalyzing ? null : _toggleCameraDevice,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _cameraDevice == CameraDevice.rear
                                      ? 'Camera actuelle: arriere'
                                      : 'Camera actuelle: avant',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickAndPredictImage() async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
      withData: true,
    );

    if (picked == null || picked.files.isEmpty) {
      return;
    }

    final file = picked.files.single;
    final bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      setState(() {
        _errorMessage = 'Impossible de lire les donnees de cette image.';
      });
      return;
    }

    await _predictFromBytes(
      bytes: bytes,
      fileName: file.name,
    );
  }

  Future<void> _captureAndPredictImage() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        preferredCameraDevice: _cameraDevice,
        imageQuality: 85,
      );

      if (image == null) {
        return;
      }

      final bytes = await image.readAsBytes();
      if (bytes.isEmpty) {
        setState(() {
          _errorMessage = 'La photo capturee est vide ou illisible.';
        });
        return;
      }

      await _predictFromBytes(
        bytes: bytes,
        fileName: image.name,
      );
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Impossible d’ouvrir la camera. Verifiez les permissions ou testez sur un appareil compatible.';
      });
    }
  }

  Future<void> _predictFromBytes({
    required Uint8List bytes,
    required String fileName,
  }) async {
    final predictionRepository = AppScope.of(context).predictionRepository;
    final backendBaseUrl = predictionRepository.apiBaseUrl;
    final navigator = Navigator.of(context);

    setState(() {
      _isAnalyzing = true;
      _errorMessage = null;
      _selectedFileName = fileName;
    });

    try {
      final prediction = await predictionRepository.predictImage(
        bytes: bytes,
        filename: fileName,
      );

      if (!mounted) return;

      setState(() {
        _lastPrediction = prediction;
      });

      navigator.pushNamed(
        prediction.isRecyclable
            ? AppRoutes.recyclableResult
            : AppRoutes.nonRecyclableResult,
        arguments: prediction,
      );
    } on Exception catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = '$error\nURL utilisee: $backendBaseUrl';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isAnalyzing = false;
        });
      }
    }
  }

  void _toggleFlash() {
    setState(() {
      _flashEnabled = !_flashEnabled;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _flashEnabled
              ? 'Mode flash active. L’application camera peut l’utiliser si l’appareil le permet.'
              : 'Mode flash desactive.',
        ),
      ),
    );
  }

  void _toggleCameraDevice() {
    setState(() {
      _cameraDevice = _cameraDevice == CameraDevice.rear
          ? CameraDevice.front
          : CameraDevice.rear;
    });
  }

  void _showScannerHelp() {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Aide au scan'),
          content: const Text(
            'Vous pouvez soit importer une image depuis la galerie, soit prendre une photo avec la camera. '
            'Le bouton de droite en bas permet de basculer entre la camera avant et arriere.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }
}

class _ScannerBackground extends StatelessWidget {
  const _ScannerBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFD8C9A6),
                Color(0xFFEDE0C5),
                Color(0xFFD1BA8F),
              ],
            ),
          ),
        ),
        Positioned(
          left: -40,
          top: 100,
          bottom: 110,
          child: Container(
            width: 148,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(44),
              gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x803FC5FF),
                  Color(0x40A7E5FF),
                  Color(0x902A9BDA),
                ],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.35),
                width: 2,
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            height: 84,
            color: Colors.white.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }
}

class _ScannerFrame extends StatelessWidget {
  const _ScannerFrame({required this.fileName});

  final String? fileName;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 340,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(34),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.75),
                  width: 2,
                ),
              ),
            ),
          ),
          const Positioned(top: 0, left: 0, child: _FrameCorner(top: true, left: true)),
          const Positioned(top: 0, right: 0, child: _FrameCorner(top: true, left: false)),
          const Positioned(bottom: 0, left: 0, child: _FrameCorner(top: false, left: true)),
          const Positioned(bottom: 0, right: 0, child: _FrameCorner(top: false, left: false)),
          Positioned(
            left: 32,
            right: 32,
            top: 88,
            bottom: 88,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: AppColors.accent,
                  width: 2,
                  strokeAlign: BorderSide.strokeAlignInside,
                ),
              ),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.86),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    fileName == null ? 'SELECT IMAGE' : fileName!,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnalysisStatusPill extends StatelessWidget {
  const _AnalysisStatusPill({
    required this.isAnalyzing,
    required this.errorMessage,
  });

  final bool isAnalyzing;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    final hasError = errorMessage != null;
    final background = hasError
        ? const Color(0xFFFFE2E0)
        : Colors.white.withValues(alpha: 0.92);
    final foreground = hasError ? const Color(0xFFBA1A1A) : AppColors.primary;
    final icon = hasError ? Icons.wifi_off : Icons.sync;
    final label = hasError
        ? 'Backend indisponible'
        : isAnalyzing
            ? 'Upload vers FastAPI...'
            : 'Pret pour un upload image';

    return Container(
      constraints: const BoxConstraints(maxWidth: 360),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: foreground),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  label,
                  style: TextStyle(
                    color: foreground,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          if (hasError) ...[
            const SizedBox(height: 8),
            Text(
              errorMessage!,
              style: const TextStyle(
                color: Color(0xFF7A1C1C),
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _DetectionCard extends StatelessWidget {
  const _DetectionCard({
    required this.prediction,
    required this.isAnalyzing,
    required this.selectedFileName,
    required this.onRecycle,
  });

  final PredictionResult? prediction;
  final bool isAnalyzing;
  final String? selectedFileName;
  final VoidCallback? onRecycle;

  @override
  Widget build(BuildContext context) {
    final title = prediction?.itemName ?? 'Pret a envoyer une image';
    final subtitle = prediction == null
        ? (selectedFileName == null
            ? 'Choisissez une image ou prenez une photo pour POST /api/predict'
            : 'Fichier choisi: $selectedFileName')
        : '${prediction!.category} - ${prediction!.disposalBin} (${prediction!.source})';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(28),
        border: const Border(
          left: BorderSide(color: AppColors.primary, width: 4),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.cloud_upload_outlined,
              color: AppColors.primary,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: onRecycle,
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(0, 44),
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 10,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            child: Text(isAnalyzing ? '...' : 'Scanner'),
          ),
        ],
      ),
    );
  }
}

class _FrameCorner extends StatelessWidget {
  const _FrameCorner({
    required this.top,
    required this.left,
  });

  final bool top;
  final bool left;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        border: Border(
          top: top ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
          bottom: !top ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
          left: left ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
          right: !left ? const BorderSide(color: AppColors.primary, width: 5) : BorderSide.none,
        ),
        borderRadius: BorderRadius.only(
          topLeft: top && left ? const Radius.circular(22) : Radius.zero,
          topRight: top && !left ? const Radius.circular(22) : Radius.zero,
          bottomLeft: !top && left ? const Radius.circular(22) : Radius.zero,
          bottomRight: !top && !left ? const Radius.circular(22) : Radius.zero,
        ),
      ),
    );
  }
}

class _RoundGlassButton extends StatelessWidget {
  const _RoundGlassButton({
    required this.icon,
    this.onPressed,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.16),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}

class _FloatingActionButton extends StatelessWidget {
  const _FloatingActionButton({
    required this.icon,
    this.onTap,
  });

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.88),
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.textPrimary),
      ),
    );
  }
}
