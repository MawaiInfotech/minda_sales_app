// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:minda_sales/bloc/coupon_detail_bloc.dart';
// import 'package:minda_sales/bloc/coupon_pdf_bloc.dart';
// import 'package:minda_sales/model/coupon_details_model.dart';
// import 'package:minda_sales/model/coupon_pdf_model.dart';
// import 'package:minda_sales/services/coupon_service.dart';
// import 'package:minda_sales/state/coupon_detail_state.dart';
// import 'package:minda_sales/state/coupon_pdf_state.dart';
// import 'package:minda_sales/utils/screen_size_config.dart';
// import 'package:provider/provider.dart';
// import 'package:qr_flutter/qr_flutter.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// import '../services/login_service.dart';
//
// class CouponDetailsPage extends StatefulWidget {
//   const CouponDetailsPage({super.key});
//
//   @override
//   State<CouponDetailsPage> createState() => _CouponDetailsPageState();
// }
//
// class _CouponDetailsPageState extends State<CouponDetailsPage> {
//   late final CouponDetailsBloc couponDetailsBloc;
//   late final CouponPdfBloc couponPdfBloc;
//
//   final List<bool> _showQRCode = [];
//
//   @override
//   void initState() {
//     super.initState();
//     final loginService = Provider.of<LoginService>(context, listen: false);
//     final couponService = Provider.of<CouponService>(context, listen: false);
//     couponDetailsBloc = CouponDetailsBloc(couponService, loginService);
//     couponDetailsBloc.init();
//     couponPdfBloc = CouponPdfBloc(couponService);
//     couponPdfBloc.init();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.red,
//         title: const Text("Coupon Details"),
//         actions: [_buildPdfDownloadBody()],
//       ),
//       body: _buildBody(),
//     );
//   }
//
//   Widget _buildBody() {
//     return BlocConsumer<CouponDetailsBloc, CouponDetailsState>(
//       bloc: couponDetailsBloc,
//       listener: (_, state) {},
//       builder: (_, state) {
//         return state.when(
//           loading: _buildLoading,
//           content: _buildContent,
//           success: _buildContent,
//           failed: (form, __) => _buildContent(form),
//         );
//       },
//     );
//   }
//
//   Widget _buildLoading(List<CouponDetailsModel> model) {
//     return const Center(child: CircularProgressIndicator());
//   }
//
//   Widget _buildContent(List<CouponDetailsModel> model) {
//     if (_showQRCode.length != model.length) {
//       _showQRCode.clear();
//       _showQRCode.addAll(List.generate(model.length, (_) => false));
//     }
//
//     return model.isEmpty ? const Center(child: Text("No Coupon Found...!")) : SafeArea(
//       child: ListView.builder(
//         padding: const EdgeInsets.all(8.0),
//         itemCount: model.length,
//         itemBuilder: (context, index) {
//           final coupon = model[index];
//           return Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               _buildHeading(coupon.title),
//               ElevatedButton(
//                 onPressed: () {
//                   setState(() {
//                     _showQRCode[index] = true;
//                   });
//                 },
//                 child: const Text("Generate QR Code"),
//               ),
//               const SizedBox(height: 20),
//               if (_showQRCode[index])
//                 Column(
//                   children: [
//                     QrImageView(
//                       data: coupon.cupon_id,
//                       size: 200,
//                       version: QrVersions.auto,
//                       backgroundColor: Colors.white,
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       "View No - ${coupon.view_no}",
//                       style: TextStyle(
//                         fontSize: 20.dw,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//             ],
//           );
//         },
//       ),
//     );
//   }
//
//   Widget _buildHeading(String title) {
//     return Padding(
//       padding: EdgeInsets.all(8.0.dw),
//       child: Text(
//         title,
//         style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
//       ),
//     );
//   }
//
//   Widget _buildPdfDownloadBody() {
//     return BlocConsumer<CouponPdfBloc, CouponPdfState>(
//       bloc: couponPdfBloc,
//       listener: (_, state) {},
//       builder: (_, state) {
//         return state.when(
//           loading: _buildPdfDownloadLoading,
//           content: _buildPdfDownloadContent,
//           success: _buildPdfDownloadContent,
//           failed: (form, __) => _buildPdfDownloadContent(form),
//         );
//       },
//     );
//   }
//
//   Widget _buildPdfDownloadLoading(CouponPdfDownloadModel model) {
//     return IconButton(onPressed: () {}, icon: const Icon(Icons.arrow_circle_down));
//   }
//
//   Widget _buildPdfDownloadContent(CouponPdfDownloadModel model) {
//     return IconButton(
//       onPressed: () async {
//         final url = model.download_url;
//         if (await canLaunchUrl(Uri.parse(url))) {
//           await launch(url);
//         } else {
//           throw 'Could not launch: $url';
//         }
//       },
//       icon: const Icon(Icons.arrow_circle_down),
//     );
//   }
// }
