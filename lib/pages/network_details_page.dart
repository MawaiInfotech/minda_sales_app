import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/network_details_bloc.dart';
import 'package:minda_sales/model/network_details_model.dart';
import 'package:minda_sales/state/network_details_state.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../services/homepage_service.dart';
import '../services/login_service.dart';
import '../themes/app_colors.dart';

class NetworkDetailsPage extends StatefulWidget {
  const NetworkDetailsPage(this.userCode, this.stateCode, this.cityCode,
      {super.key});

  final String userCode;
  final String stateCode;
  final String cityCode;

  @override
  State<NetworkDetailsPage> createState() => _NetworkDetailsPageState();
}

class _NetworkDetailsPageState extends State<NetworkDetailsPage> {
  late LoginService loginService;

  late HomePageService homePageService;

  late NetworkDetailsBloc networkDetailsBloc;

  @override
  void initState() {
    super.initState();
    loginService = Provider.of<LoginService>(context, listen: false);
    homePageService = Provider.of<HomePageService>(context, listen: false);
    networkDetailsBloc = NetworkDetailsBloc(homePageService, loginService);
    networkDetailsBloc.init(widget.userCode, widget.stateCode, widget.cityCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Customer List"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<NetworkDetailsBloc, NetworkDetailsState>(
      bloc: networkDetailsBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildLoading,
            content: _buildContent,
            success: _buildContent,
            failed: (form, __) => _buildContent(form));
      },
    );
  }

  Widget _buildLoading(List<NetworkDetailsModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<NetworkDetailsModel> model) {
    return SingleChildScrollView(
        child: Column(
      children: [
       // _buildBoldHeadingText("Customer List"),
        _buildCustomerList(model),
      ],
    ));
  }

  _buildBoldHeadingText(String title) {
    return Container(
      width: ScreenSizeConfig.getFullWidth,
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                AppColors.blue,
                AppColors.orangeShade300,
              ],
          ),
      ),
      child: Padding(
        padding: EdgeInsets.all(8.0.dw),
        child: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
        ),
      ),
    );
  }

  _buildCustomerList(List<NetworkDetailsModel> model) {
    return ListView.builder(
      itemCount: model.length,
      shrinkWrap: true,
      physics: const ScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 5.dw, horizontal: 10.dw),
          child: Card(
            color: AppColors.grey.shade100,
            child: Padding(
              padding:
                  EdgeInsets.only(left: 10.0.dw, bottom: 10.dw, top: 10.dw),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCardRow("Firm/Shop", model[index].firm),
                  _buildCardRow("Name",      model[index].name),
                  _buildCardRow("Mobile",    model[index].mobNo),
                  _buildCardRow("Type",      model[index].subType),
                  _buildCardRow("Address",   model[index].address),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  _buildCardRow(String heading, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildHeading(heading),
        _buildColon(),
        _buildSideText(text)
      ],
    );
  }

  _buildText(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(3.0.dw),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
            fontSize: 14.dw, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }

  _buildText1(String title, Color color) {
    return Padding(
      padding: EdgeInsets.all(3.0.dw),
      child: Text(
        title,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 13.dw, color: color),
      ),
    );
  }

  _buildHeading(String heading) {
    return SizedBox(
      width: 120.dw,
      child: _buildText(heading, Colors.orange),
    );
  }

  _buildColon() {
    return SizedBox(
      width: 20.dw,
      child: _buildText(":", AppColors.black),
    );
  }

  _buildSideText(String text) {
    return Expanded(child: _buildText1(text, AppColors.black));
  }
}
