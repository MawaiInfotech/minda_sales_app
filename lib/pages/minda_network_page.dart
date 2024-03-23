import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/city_list_bloc.dart';
import 'package:minda_sales/bloc/network_state_bloc.dart';
import 'package:minda_sales/model/city_list_model.dart';
import 'package:minda_sales/pages/network_details_page.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/city_list_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

import '../bloc/state_code_bloc.dart';
import '../model/state_code_model.dart';
import '../services/login_service.dart';
import '../state/state_code_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class MindaNetworkPage extends StatefulWidget {
  const MindaNetworkPage({super.key});

  @override
  State<MindaNetworkPage> createState() => _MindaNetworkPageState();
}

class _MindaNetworkPageState extends State<MindaNetworkPage> {

  List user= ["Dealer","Silca Point"];
  List userCodeList= ["DE","SP"];

  ValueNotifier<String> stateName = ValueNotifier("UTTAR PRADESH");
  ValueNotifier<String> stateCode = ValueNotifier("UTPR");
  ValueNotifier<String> usertype = ValueNotifier("Dealer");
  ValueNotifier<String> userCode = ValueNotifier("DE");

  late LoginService loginService;
  
  late HomePageService homePageService;
  
  late CityListBloc cityListBloc;

  late NetworkStateBloc networkStateBloc;

  @override
  void initState() {
    super.initState();
    loginService = Provider.of<LoginService>(context, listen: false);
    homePageService = Provider.of<HomePageService>(context, listen: false);
    networkStateBloc = NetworkStateBloc(homePageService);
    networkStateBloc.init();
    cityListBloc = CityListBloc(homePageService, loginService);
    cityListBloc.init("UTPR", "DE");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppTopBar("Near-by City"),
      body: Column(
        children: [
          //_buildBoldHeadingText("Near-by City"),
          _buildStateListBody(),
          _buildUserTypeContent(),
          const Divider(color: AppColors.blue,),
          _buildCityListBody()
      ],
    ),
    );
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
                AppColors.orangeShade300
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

  _buildStateListBody(){
    return BlocConsumer<NetworkStateBloc, StateCodeState>(
      bloc: networkStateBloc,
      listener: (_, state){},
      builder: (_, state){
        return state.when(
            loading: _buildStateCodeLoading,
            content: _buildStateCodeContent,
            success: _buildStateCodeContent,
            failed: (form, __) => _buildStateCodeContent(form));
      },
    );
  }

  Widget _buildStateCodeLoading(List<StateCodeModel> model){
    return const Center(child: CircularProgressIndicator(),);
  }

  Widget  _buildStateCodeContent(List<StateCodeModel> model){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 5.0.dh,horizontal: 10.dw),
      child: Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: InkWell(
          onTap: (){
            _buildStateListDialog(model);
          },
          child: Container(
            alignment: Alignment.centerLeft,
            height: 60.dh,
            padding: EdgeInsets.all(10.dw),
            width: double.infinity,
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(width: 1.dw,color: AppColors.blue.shade100)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ValueListenableBuilder<String>(
                  valueListenable: stateName,
                  builder: (context, value, child) => Text(
                    stateName.value,
                    style: TextStyle(
                        color:  AppColors.black,fontSize: 15.dw),
                  ),
                ),
                const Icon(Icons.arrow_drop_down)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _buildStateListDialog(List<StateCodeModel> model) {
    final listNotifier = SearchableStateListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            // contentPadding: EdgeInsets.all(10.dw),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Select or search User",
                  style:
                  TextStyle(fontSize: 16.dw, fontWeight: FontWeight.w500),
                ),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration:  InputDecoration(
                      hintText: "search here...",
                      hintStyle: TextStyle(fontSize: 14.dw),
                      prefixIcon: Icon(
                        Icons.search,
                        color: AppColors.black,
                        size: 22.dw,
                      )),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                height: 200.dw,
                child:ValueListenableBuilder<List<StateCodeModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget){
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    stateName.value = list[index].name;
                                    stateCode.value = list[index].code;
                                    Navigator.pop(context);
                                    cityListBloc.init(stateCode.value,userCode.value);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(list[index].name,style: TextStyle(fontSize: 15.dw),),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.all(5.0.dw),
                                  child: Divider(
                                    height: 0.8.dh,
                                    thickness: 1.dw,
                                    color: AppColors.grey,
                                  ),
                                )
                              ],
                            );
                          });
                    }
                )
            ),
            actionsPadding: EdgeInsets.symmetric(vertical: 0.dw),
            actions: [
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "close",
                    style: TextStyle(color: AppColors.black, fontSize: 18.dw),
                  ),
                ),
              )
            ],
          );
        });
  }

  Widget  _buildUserTypeContent(){
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 10.0.dh,horizontal: 10.dw),
      child: Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.dw)
        ),
        child: InkWell(
          onTap: (){
            _buildUserListDialog();
          },
          child: Container(
            alignment: Alignment.centerLeft,
            height: 60.dh,
            padding: EdgeInsets.all(10.dw),
            width: double.infinity,
            decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(width: 1.dw,color: AppColors.blue.shade100)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ValueListenableBuilder<String>(
                  valueListenable: usertype,
                  builder: (context, value, child) => Text(
                    usertype.value,
                    style: TextStyle(
                        color:  AppColors.black,fontSize: 15.dw),
                  ),
                ),
                const Icon(Icons.arrow_drop_down)
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _buildUserListDialog() {
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            // actionsPadding: EdgeInsets.all(5.dw),
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            // contentPadding: EdgeInsets.all(10.dw),

            content: Container(
                width: ScreenSizeConfig.getFullWidth,
                height: 100.dw,
                alignment: Alignment.center,
                child:ListView.builder(
                    itemCount: user.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              usertype.value = user[index];
                              userCode.value = userCodeList[index];
                              Navigator.pop(context);
                              cityListBloc.init(stateCode.value, userCode.value);
                            },
                            child: Padding(
                              padding: EdgeInsets.all(5.0.dw),
                              child: Text(user[index],style: TextStyle(fontSize: 15.dw),),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(5.0.dw),
                            child: Divider(
                              height: 0.8.dh,
                              thickness: 1.dw,
                              color: AppColors.grey,
                            ),
                          )
                        ],
                      );
                    })
            ),

          );
        });
  }

  _buildCityListBody() {
    return BlocConsumer<CityListBloc, CityListState>(
      bloc: cityListBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildCityListLoading,
            content: _buildCityListContent,
            success: _buildCityListContent,
            failed: (form, __) => _buildCityListContent(form));
      },
    );
  }

  Widget _buildCityListLoading(List<CityListModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildCityListContent(List<CityListModel> model) {
    return Expanded(
      child: ListView.builder(
        itemCount: model.length,
        shrinkWrap: true,
        physics: const ScrollPhysics(),
        itemBuilder: (BuildContext context, int index) {
          return InkWell(
            onTap: (){
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => NetworkDetailsPage(userCode.value, stateCode.value, model[index].code)));
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 20.dw,vertical: 15.dh),
              decoration: BoxDecoration(
                color: (index % 2 == 0) ? Colors.grey.shade50: AppColors.blue.shade50
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(model[index].name,style: TextStyle(fontSize: 15.dw,fontWeight: FontWeight.w400),),
                  Icon(Icons.arrow_forward,size: 22.dw,)
                ],
              ),
            ),
          );

        },
      ),
    );
  }

}


class SearchableStateListNotifier extends ValueNotifier<List<StateCodeModel>> {
  SearchableStateListNotifier(super.value) {
    initialValue = value;
    //  print("INITIAL VALUE WAS $value");
  }

  late List<StateCodeModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue.where((e) => e.name.toLowerCase().startsWith(query)).toList();
    }
    notifyListeners();
  }
}
