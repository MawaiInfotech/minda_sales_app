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
    cameras = await availableCameras();

    if (cameras.isEmpty) {
      log('No cameras available');
      return;
    }

    // Default to rear camera if available
    final CameraDescription selectedCamera = cameras.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.back,
      orElse: () => cameras.first,
    );

    onNewCameraSelected(selectedCamera);
    _isRearCameraSelected = selectedCamera.lensDirection == CameraLensDirection.back;

    setState(() {});
  }

  void onNewCameraSelected(CameraDescription cameraDescription) async {
    final previousCameraController = controller;
    final CameraController cameraController = CameraController(
      cameraDescription,
      currentResolutionPreset,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    await previousCameraController?.dispose();

    setState(() {
      controller = cameraController;
    });

    cameraController.addListener(() {
      if (mounted) setState(() {});
    });

    try {
      await cameraController.initialize();
    } on CameraException catch (e) {
      log('Error initializing camera: $e');
    }

    if (mounted) {
      setState(() {
        _isCameraInitialized = controller!.value.isInitialized;
      });
    }
  }

  void onViewFinderTap(TapDownDetails details, BoxConstraints constraints) {
    if (controller == null) return;

    final offset = Offset(
      details.localPosition.dx / constraints.maxWidth,
      details.localPosition.dy / constraints.maxHeight,
    );
    controller!.setExposurePoint(offset);
    controller!.setFocusPoint(offset);
  }

  Future<XFile?> takePicture() async {
    final CameraController? cameraController = controller;
    if (cameraController == null || cameraController.value.isTakingPicture) return null;

    try {
      XFile file = await cameraController.takePicture();
      return file;
    } on CameraException catch (e) {
      log('Error occurred while taking picture: $e');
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
                        onTap: () {
                          if (isImageReady) return;
                          _isCameraInitialized = false;

                          final nextCamera = cameras.firstWhere(
                                (cam) =>
                            cam.lensDirection ==
                                (_isRearCameraSelected
                                    ? CameraLensDirection.front
                                    : CameraLensDirection.back),
                            orElse: () => cameras.first,
                          );

                          onNewCameraSelected(nextCamera);
                          _isRearCameraSelected = !_isRearCameraSelected;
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
                                  final rawImage = await takePicture();
                                  if (rawImage == null) return;

                                  File imageFile = File(rawImage.path);
                                  int timestamp = DateTime.now().millisecondsSinceEpoch;
                                  final directory = await getApplicationDocumentsDirectory();
                                  String fileFormat = imageFile.path.split('.').last;

                                  await imageFile.copy('${directory.path}/$timestamp.$fileFormat');

                                  setState(() {
                                    isImageReady = true;
                                  });

                                  refreshAlreadyCapturedImages();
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
