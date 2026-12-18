import 'dart:developer';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class CameraScreen extends StatefulWidget {
  final CameraDevice camera;

  const CameraScreen({Key? key, required this.camera}) : super(key: key);

  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> with WidgetsBindingObserver {
  List<CameraDescription> cameras = [];
  CameraController? controller;
  File? _capturedImage;
  bool _isCameraInitialized = false;
  bool _isCameraPermissionGranted = false;
  bool _isRearCameraSelected = false;
  bool isImageReady = false;
  List<File> allFileList = [];

  final resolutionPresets = ResolutionPreset.values;
  ResolutionPreset currentResolutionPreset = ResolutionPreset.medium;

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    getPermissionStatus();
    super.initState();
  }

  @override
  void dispose() {
    controller?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    log("disposed");
    super.dispose();
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = controller;

    if (cameraController == null ||
        !cameraController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _reinitializeCamera();
    }
  }

  Future<void> _reinitializeCamera() async {
    if (!mounted || cameras.isEmpty) {
      return;
    }

    final currentCamera = cameras.firstWhere(
          (camera) =>
      camera.lensDirection ==
          (_isRearCameraSelected
              ? CameraLensDirection.back
              : CameraLensDirection.front),
      orElse: () => cameras.first,
    );

    await onNewCameraSelected(currentCamera);
  }

  Future<void> onNewCameraSelected(
      CameraDescription cameraDescription) async {
    final oldController = controller;

    final newController = CameraController(
      cameraDescription,
      currentResolutionPreset,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    if (mounted) {
      setState(() {
        _isCameraInitialized = false;
        controller = newController;
      });
    }

    await oldController?.dispose();

    try {
      await newController.initialize();

      if (!mounted) {
        await newController.dispose();
        return;
      }

      await newController.setFocusMode(
        FocusMode.auto,
      );

      await newController.setExposureMode(
        ExposureMode.auto,
      );

      setState(() {
        _isCameraInitialized = true;
      });

      // Let autofocus/exposure settle.
      await Future.delayed(
        const Duration(milliseconds: 300),
      );
    } on CameraException catch (e) {
      log(
        "Error initializing camera: "
            "${e.code} - ${e.description}",
      );

      if (mounted) {
        setState(() {
          _isCameraInitialized = false;
        });
      }
    }
  }
  Future<void> getPermissionStatus() async {
    await Permission.camera.request();
    var status = await Permission.camera.status;

    if (status.isGranted) {
      log('Camera Permission: GRANTED');
      setState(() => _isCameraPermissionGranted = true);
      await initializeCameras();
    } else {
      log('Camera Permission: DENIED');
    }
  }

  Future<void> initializeCameras() async {
    try {
      cameras = await availableCameras();

      if (cameras.isEmpty) {
        log('No cameras available');
        return;
      }

      final desiredDirection = widget.camera == CameraDevice.front
          ? CameraLensDirection.front
          : CameraLensDirection.back;

      final selectedCamera = cameras.firstWhere(
            (camera) => camera.lensDirection == desiredDirection,
        orElse: () => cameras.first,
      );

      _isRearCameraSelected =
          selectedCamera.lensDirection == CameraLensDirection.back;

      await onNewCameraSelected(selectedCamera);
    } catch (e) {
      log('Camera initialization error: $e');
    }
  }

  void onViewFinderTap(
      TapDownDetails details,
      BoxConstraints constraints,
      ) {
    final cameraController = controller;

    if (cameraController == null ||
        !cameraController.value.isInitialized) {
      return;
    }

    final offset = Offset(
      details.localPosition.dx / constraints.maxWidth,
      details.localPosition.dy / constraints.maxHeight,
    );

    try {
      cameraController.setExposurePoint(offset);
      cameraController.setFocusPoint(offset);
    } catch (e) {
      log("Error setting focus/exposure point: $e");
    }
  }

  // void onNewCameraSelected(CameraDescription cameraDescription) async {
  //   final previousCameraController = controller;
  //   final CameraController cameraController = CameraController(
  //     cameraDescription,
  //     currentResolutionPreset,
  //     imageFormatGroup: ImageFormatGroup.jpeg,
  //   );
  //
  //   await previousCameraController?.dispose();
  //
  //   setState(() {
  //     controller = cameraController;
  //   });
  //
  //   cameraController.addListener(() {
  //     if (mounted) setState(() {});
  //   });
  //
  //   try {
  //     await cameraController.initialize();
  //   } on CameraException catch (e) {
  //     log('Error initializing camera: $e');
  //   }
  //
  //   if (mounted) {
  //     setState(() {
  //       _isCameraInitialized = controller!.value.isInitialized;
  //     });
  //   }
  // }
  //
  // void onViewFinderTap(TapDownDetails details, BoxConstraints constraints) {
  //   if (controller == null) return;
  //
  //   final offset = Offset(
  //     details.localPosition.dx / constraints.maxWidth,
  //     details.localPosition.dy / constraints.maxHeight,
  //   );
  //   controller!.setExposurePoint(offset);
  //   controller!.setFocusPoint(offset);
  // }

  Future<XFile?> takePicture() async {
    final cameraController = controller;

    if (cameraController == null) {
      log("Camera controller is null");
      return null;
    }

    if (!cameraController.value.isInitialized) {
      log("Camera is not initialized");
      return null;
    }

    if (cameraController.value.isTakingPicture) {
      log("Camera is already taking picture");
      return null;
    }

    if (cameraController.value.hasError) {
      log(
        "Camera has error: ${cameraController.value.errorDescription}",
      );
      return null;
    }

    try {
      // Give camera autofocus/exposure a moment to settle.
      await Future.delayed(
        const Duration(milliseconds: 300),
      );

      final XFile file =
      await cameraController.takePicture();

      final fileSize = await File(file.path).length();

      log(
        "Captured image: ${file.path}, size: $fileSize bytes",
      );

      // A very small file is suspicious.
      if (fileSize < 10 * 1024) {
        log("Captured image seems invalid/too small");
        return null;
      }

      return file;
    } on CameraException catch (e) {
      log(
        "CameraException while taking picture: "
            "${e.code} - ${e.description}",
      );
      return null;
    } catch (e) {
      log("Error while taking picture: $e");
      return null;
    }
  }

  Future<void> refreshAlreadyCapturedImages() async {
    final directory = await getApplicationDocumentsDirectory();
    List<FileSystemEntity> fileList = await directory.list().toList();
    allFileList.clear();

    List<Map<int, dynamic>> fileNames = [];

    for (var file in fileList) {
      if (file.path.endsWith('.jpg')) {
        allFileList.add(File(file.path));
        String name = file.path.split('/').last.split('.').first;
        fileNames.add({0: int.parse(name), 1: file.path.split('/').last});
      }
    }

    if (fileNames.isNotEmpty) {
      final recentFile = fileNames.reduce((curr, next) => curr[0] > next[0] ? curr : next);
      String recentFileName = recentFile[1];
      _capturedImage = File('${directory.path}/$recentFileName');
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _isCameraPermissionGranted
          ? cameras.isNotEmpty && _isCameraInitialized
          ? Container(
        color: AppColors.black,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AspectRatio(
              aspectRatio: 1 / controller!.value.aspectRatio,
              child: Stack(
                children: [
                  CameraPreview(
                    controller!,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTapDown: (details) => onViewFinderTap(details, constraints),
                        );
                      },
                    ),
                  ),
                  if (isImageReady)
                    AspectRatio(
                      aspectRatio: 1 / controller!.value.aspectRatio,
                      child: Container(
                        width: 200.dw,
                        decoration: BoxDecoration(
                          color: AppColors.black,
                          border: Border.all(color: AppColors.white, width: 2),
                          image: _capturedImage != null
                              ? DecorationImage(
                            image: FileImage(_capturedImage!),
                            fit: BoxFit.cover,
                          )
                              : null,
                        ),
                      ),
                    ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () async {
                          if (isImageReady || !_isCameraInitialized) {
                            return;
                          }

                          final nextDirection = _isRearCameraSelected
                              ? CameraLensDirection.front
                              : CameraLensDirection.back;

                          final nextCamera = cameras.firstWhere(
                                (cam) => cam.lensDirection == nextDirection,
                            orElse: () => cameras.first,
                          );

                          setState(() {
                            _isCameraInitialized = false;
                          });

                          await onNewCameraSelected(nextCamera);

                          if (!mounted) return;

                          setState(() {
                            _isRearCameraSelected =
                                nextCamera.lensDirection == CameraLensDirection.back;
                          });
                        },
                        child: const Stack(
                          alignment: Alignment.center,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Icon(Icons.circle, color: Colors.black38, size: 60),
                            ),
                            Icon(Icons.flip_camera_android, color: AppColors.white, size: 30),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Container(
                        color: AppColors.black.withOpacity(0.5),
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                        child: Row(
                          mainAxisAlignment: isImageReady
                              ? MainAxisAlignment.spaceBetween
                              : MainAxisAlignment.center,
                          children: [
                            if (isImageReady)
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    isImageReady = false;
                                  });
                                },
                                child: const Icon(Icons.cancel, color: AppColors.white, size: 60),
                              ),
                            if (!isImageReady)
                              InkWell(
                                onTap: () async {
                                  if (!_isCameraInitialized || isImageReady) {
                                    return;
                                  }

                                  final rawImage = await takePicture();

                                  if (rawImage == null) {
                                    if (!mounted) return;

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Unable to capture image. Please try again.",
                                        ),
                                      ),
                                    );

                                    return;
                                  }

                                  try {
                                    final imageFile = File(rawImage.path);

                                    final directory =
                                    await getApplicationDocumentsDirectory();

                                    final timestamp =
                                        DateTime.now().millisecondsSinceEpoch;

                                    final extension =
                                        rawImage.path.split('.').last;

                                    final savedFile = File(
                                      '${directory.path}/$timestamp.$extension',
                                    );

                                    await imageFile.copy(savedFile.path);

                                    final fileSize = await savedFile.length();

                                    if (fileSize < 10 * 1024) {
                                      if (!mounted) return;

                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Captured image is invalid. Please try again.",
                                          ),
                                        ),
                                      );

                                      return;
                                    }

                                    if (!mounted) return;

                                    setState(() {
                                      _capturedImage = savedFile;
                                      isImageReady = true;
                                    });
                                  } catch (e) {
                                    log("Error saving captured image: $e");

                                    if (!mounted) return;

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          "Unable to save image. Please try again.",
                                        ),
                                      ),
                                    );
                                  }
                                },
                                child: const Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Icon(Icons.circle, color: Colors.white38, size: 80),
                                    Icon(Icons.circle, color: AppColors.white, size: 65),
                                  ],
                                ),
                              ),
                            if (isImageReady)
                              GestureDetector(
                                onTap: () {
                                  if (_capturedImage != null) {
                                    Navigator.pop(context, _capturedImage);
                                  }
                                },
                                child: const Icon(Icons.check_circle, color: AppColors.white, size: 60),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      )
          : const Center(child: Text('LOADING', style: TextStyle(color: AppColors.white)))
          : const Center(child: Text('Camera permission not granted', style: TextStyle(color: Colors.white))),
    );
  }
}
