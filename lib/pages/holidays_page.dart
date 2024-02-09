import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/holiday_bloc.dart';
import 'package:minda_sales/model/holiday_model.dart';
import 'package:minda_sales/state/holiday_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../services/homepage_service.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class HolidayPage extends StatefulWidget {
  const HolidayPage({super.key});

  @override
  State<HolidayPage> createState() => _HolidayPageState();
}

class _HolidayPageState extends State<HolidayPage> {

  late HolidayBloc holidayBloc;

  @override
  void initState() {
    super.initState();
    final homePageService =
    Provider.of<HomePageService>(context, listen: false);
    holidayBloc = HolidayBloc(homePageService);
    holidayBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar(),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<HolidayBloc, HolidayState>(
      bloc: holidayBloc,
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

  Widget _buildLoading(List<HolidayModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<HolidayModel> model) {
    return Column(
      children: [
        _buildBoldHeadingText("Holidays"),
       _buildHolidayList(model),
      ],
    );
  }

  _buildHolidayList(List<HolidayModel> model){
    return ListView.builder(
      physics: const ScrollPhysics(),
      shrinkWrap: true,
      itemCount: model.length,

      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: EdgeInsets.all(10.dw),
          child:  Card(
            child: Row(
              children: [
                Container(
                    width: 3.dw,
                    height: 70.dw,
                    color:AppColors.blue
                ),
                Padding(
                  padding:  EdgeInsets.all(8.0.dw),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          _buildHeadingText("Date :  "),
                          _buildText(model[index].holidayDate)
                        ],
                      ),
                      Row(
                        children: [
                          _buildHeadingText("Name :  "),
                          _buildText(model[index].name)
                        ],
                      ),

                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  _buildHeadingText(String text){
    return Padding(
      padding: EdgeInsets.all(4.0.dw),
      child: Text(text,style: TextStyle(fontSize: 15.dw, fontWeight: FontWeight.bold),),
    );
  }

  _buildText(String text){
    return SizedBox(
        width: ScreenSizeConfig.dWidth/2.2.dw,
        child: Text(text,style: TextStyle(fontSize: 14.dw),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,));
  }

  _buildBoldHeadingText(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw,),
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
                colors: [AppColors.blue, AppColors.orangeShade300])),
        child: Padding(
          padding: EdgeInsets.all(8.0.dw),
          child: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.dw),
          ),
        ),
      ),
    );
  }
}
