import 'dart:developer';
import 'dart:io';
import 'package:audioplayers/audioplayers.dart';

import 'package:flutter/material.dart';
import 'package:minda_sales/services/coupon_service.dart';
import 'package:provider/provider.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

import '../bloc/scan_coupon_bloc.dart';


class ScanCouponPage extends StatefulWidget {
  const ScanCouponPage({super.key});

  @override
  State<ScanCouponPage> createState() => _ScanCouponPageState();
}

class _ScanCouponPageState extends State<ScanCouponPage> {

  late CouponService couponService;
  late ScanCouponBloc scanCouponBloc;

  @override
  void initState() {
    couponService = Provider.of<CouponService>(context, listen: false);
    scanCouponBloc = ScanCouponBloc(couponService);
    super.initState();
  }

  Barcode? result;
  QRViewController? controller;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  final player = AudioPlayer();

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      //controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildQrView(context),
    );
  }

  Widget _buildQrView(BuildContext context) {
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = (MediaQuery.of(context).size.width < 400 || MediaQuery.of(context).size.height < 400) ? 250.0 : 300.0;
    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
          borderColor: Colors.red,
          borderRadius: 10,
          borderLength: 30,
          borderWidth: 10,
          cutOutSize: scanArea
      ),
      onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        result = scanData;
        if(result?.code!= null){
          //     print("Hello\n");
          scanQR(result!.code.toString());
          controller.pauseCamera();
          // scanCouponBloc.init(result);
          // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User UnAuthorized")));
        }
      });
    });
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('no Permission'),
        ),
      );
    }
  }

  scanQR(String barCode) async{

    await scanCouponBloc.init(barCode);
    final state= scanCouponBloc.state;
    state.maybeWhen(
        content: (message) async {
         // await insertBarcodeBloc.init(model.qr_Code,context);

             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(backgroundColor:Colors.green,content: Text("Insert Barcode Successfully",)));
          // Navigator.pop(context);
        },
        failed: (model, message) async {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor:Colors.red,content: Text(message,)));
          Navigator.pop(context);
        },
        orElse: (){

        });
  }

}
