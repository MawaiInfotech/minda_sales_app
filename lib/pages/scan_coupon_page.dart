// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';
// import 'package:minda_sales/widgets/app_top_bar.dart';
// import 'package:provider/provider.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';
//
// import '../bloc/scan_coupon_bloc.dart';
// import '../services/coupon_service.dart';
//
// class ScanCouponPage extends StatefulWidget {
//   const ScanCouponPage({super.key});
//
//   @override
//   State<ScanCouponPage> createState() => _ScanCouponPageState();
// }
//
// class _ScanCouponPageState extends State<ScanCouponPage> {
//   late CouponService couponService;
//   late ScanCouponBloc scanCouponBloc;
//   final player = AudioPlayer();
//   String? lastScannedCode;
//
//   @override
//   void initState() {
//     super.initState();
//     couponService = Provider.of<CouponService>(context, listen: false);
//     scanCouponBloc = ScanCouponBloc(couponService);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final scanAreaSize = MediaQuery.of(context).size.width * 0.8;
//
//     return Scaffold(
//       appBar: const AppTopBar('Scan QR Code'),
//       body: Stack(
//         children: [
//           // QR Code Scanner
//           MobileScanner(
//             onDetect: (barcodeCapture) {
//               final barcode = barcodeCapture.barcodes.first;
//               if (barcode.rawValue != null) {
//                 final code = barcode.rawValue!;
//                 if (code != lastScannedCode) {
//                   lastScannedCode = code;
//                   _handleQRCode(code);
//                 }
//               } else {
//                 debugPrint('Failed to scan QR Code.');
//               }
//             },
//             fit: BoxFit.cover,
//           ),
//           // Scanner Overlay
//           Center(
//             child: Container(
//               width: scanAreaSize,
//               height: scanAreaSize,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.green, width: 4),
//                 borderRadius: BorderRadius.circular(12),
//               ),
//             ),
//           ),
//           // Black transparent overlay around the scan area
//           Positioned.fill(
//             child: IgnorePointer(
//               child: Container(
//                 color: Colors.black.withOpacity(0.5),
//                 child: Center(
//                   child: Container(
//                     width: scanAreaSize,
//                     height: scanAreaSize,
//                     color: Colors.transparent,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _handleQRCode(String qrCode) async {
//     await scanCouponBloc.init(qrCode);
//     final state = scanCouponBloc.state;
//     state.maybeWhen(
//       success: (model, message) async {
//         ScaffoldMessenger.of(context).showSnackBar(
//            SnackBar(
//             backgroundColor: Colors.green,
//             content: Text(message!),
//              duration: const Duration(seconds: 4),
//           ),
//         );
//         Navigator.pop(context);
//       },
//       failed: (model, message) async {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             backgroundColor: Colors.red,
//             content: Text(message),
//           ),
//         );
//         Navigator.pop(context);
//       },
//       orElse: () {},
//     );
//   }
// }
