import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/pending_order_pdf_bloc.dart';
import 'package:minda_sales/bloc/pending_qty_bloc.dart';
import 'package:minda_sales/bloc/po_employee_list_bloc.dart';
import 'package:minda_sales/model/pending_order_pdf_model.dart';
import 'package:minda_sales/model/pending_qty_model.dart';
import 'package:minda_sales/services/order_service.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/pending_order_pdf_state.dart';
import 'package:minda_sales/state/pending_qty_state.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../bloc/employee_list_bloc.dart';
import '../model/employee_list_model.dart';
import '../prefbox.dart';
import '../state/employee_list_state.dart';
import '../themes/app_colors.dart';
import '../utils/screen_size_config.dart';

class PendingOrderPage extends StatefulWidget {
  const PendingOrderPage({super.key});

  @override
  State<PendingOrderPage> createState() => _PendingOrderPageState();
}

class _PendingOrderPageState extends State<PendingOrderPage> {
  ValueNotifier<String> user = ValueNotifier("Select User");
  ValueNotifier<String> custCode = ValueNotifier("");

  late ProductService productService;

  late OrderService orderService;

  late PoEmployeeListBloc poEmployeeListBloc;

  late PendingQtyBloc pendingQtyBloc;

  late PendingOrderPdfBloc pendingOrderPdfBloc;

  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    orderService = Provider.of<OrderService>(context, listen: false);
    poEmployeeListBloc = PoEmployeeListBloc(orderService);
    poEmployeeListBloc.init();
    pendingQtyBloc = PendingQtyBloc(
      orderService,
    );
    pendingQtyBloc.init(custCode.value);
    pendingOrderPdfBloc = PendingOrderPdfBloc(
      orderService,
    );
    pendingOrderPdfBloc.init(userType == "E" ? custCode.value : userCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: _buildFloatingButtonBody(),
        body: _buildPendingQtyBody());
  }

  _buildPendingQtyBody() {
    return BlocConsumer<PendingQtyBloc, PendingQtyState>(
      bloc: pendingQtyBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildPendingQtyLoading,
            content: _buildPendingQtyContent,
            success: _buildPendingQtyContent,
            failed: (form, __) => _buildPendingQtyContent(form));
      },
    );
  }

  Widget _buildPendingQtyLoading(List<PendingQtyModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildPendingQtyContent(List<PendingQtyModel> model) {
    return Column(
      children: [
        userType == "E" ? _buildEmployeeListBody() : const SizedBox(),
        _buildTableHeadingRow(),
        _buildPendingQtyList(model)
      ],
    );
  }

  _buildEmployeeListBody() {
    return BlocConsumer<PoEmployeeListBloc, EmployeeListState>(
      bloc: poEmployeeListBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildEmployeeLoading,
            content: _buildEmployeeContent,
            success: _buildEmployeeContent,
            failed: (form, __) => _buildEmployeeContent(form));
      },
    );
  }

  Widget _buildEmployeeLoading(List<EmployeeListModel> model) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildEmployeeContent(List<EmployeeListModel> model) {
    return InkWell(
      onTap: () {
        _buildUserListDialog(model);
      },
      child: Container(
        width: ScreenSizeConfig.getFullWidth,
        margin: EdgeInsets.symmetric(vertical: 10.dw, horizontal: 5.dw),
        padding: EdgeInsets.all(1.dw),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.dw), color: AppColors.blue),
        child: Container(
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.all(10.dw),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ValueListenableBuilder<String>(
                valueListenable: user,
                builder: (context, value, child) => Text(
                  user.value,
                  style: TextStyle(
                      color: (user.value == "Select User")
                          ? AppColors.grey.shade700
                          : AppColors.black),
                ),
              ),
              const Icon(Icons.arrow_drop_down)
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _buildUserListDialog(List<EmployeeListModel> model) {
    final listNotifier = SearchableEmployeeListNotifier(model);
    return showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10))),
            titlePadding:
                EdgeInsets.symmetric(horizontal: 20.dw, vertical: 5.dh),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 20.dw, vertical: 5.dh),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    "Select or search Customer",
                    style: TextStyle(
                        fontSize: 18.dw,
                        fontWeight: FontWeight.w500,
                        color: AppColors.blue),
                  ),
                ),
                SizedBox(
                  height: 10.dh,
                ),
                TextFormField(
                  onChanged: listNotifier.filterBasedOn,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(5.dw),
                    hintText: "search here...",
                    hintStyle: TextStyle(fontSize: 14.dw),
                    prefixIcon: Icon(
                      Icons.search,
                      color: AppColors.black,
                      size: 22.dw,
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.grey.shade300,
                        ),
                        borderRadius: BorderRadius.circular(30.dw)),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.grey.shade300),
                        borderRadius: BorderRadius.circular(30.dw)),
                  ),
                )
              ],
            ),
            content: SizedBox(
                width: ScreenSizeConfig.getFullWidth,
                //  height: 200.dw,
                child: ValueListenableBuilder<List<EmployeeListModel>>(
                    valueListenable: listNotifier,
                    builder: (context, list, widget) {
                      return ListView.builder(
                          itemCount: list.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                InkWell(
                                  onTap: () {
                                    user.value = list[index].custName;
                                    custCode.value = list[index].custCode;
                                    Navigator.pop(context);
                                    pendingQtyBloc.init(custCode.value);
                                    pendingOrderPdfBloc.init(custCode.value);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: EdgeInsets.all(5.0.dw),
                                    child: Text(
                                      "${list[index].custName} - ${list[index].mobileNo}",
                                      style: TextStyle(fontSize: 15.dw),
                                    ),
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
                    })),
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

  _buildTableHeadingRow() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.dh),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
              flex: 3,
              child: Text(
                "Order No.",
                style: TextStyle(fontSize: 11.dw, fontWeight: FontWeight.bold),
              )),
          Expanded(
              flex: 3,
              child: Text(
                "Date",
                style: TextStyle(fontSize: 11.dw, fontWeight: FontWeight.bold),
              )),
          Expanded(
              flex: 2,
              child: Text(
                "Product",
                style: TextStyle(fontSize: 11.dw, fontWeight: FontWeight.bold),
              )),
          Expanded(
              flex: 2,
              child: Text(
                "Ord Qty.",
                style: TextStyle(fontSize: 11.dw, fontWeight: FontWeight.bold),
              )),
          Expanded(
              flex: 2,
              child: Text(
                "Inv Qty.",
                style: TextStyle(fontSize: 11.dw, fontWeight: FontWeight.bold),
              )),
          Expanded(
              flex: 2,
              child: Text(
                "Bal Qty.",
                style: TextStyle(fontSize: 11.dw, fontWeight: FontWeight.bold),
              )),
        ],
      ),
    );
  }

  _buildPendingQtyList(List<PendingQtyModel> model) {
    return Expanded(
      child: Container(
        color: AppColors.white,
        child: ListView.builder(
          itemCount: model.length,
          shrinkWrap: true,
          physics: const ScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    flex: 3,
                    child: Container(
                        padding: EdgeInsets.all(2.dw),
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColors.grey.shade200, width: 0.5)),
                        child: Text(
                          model[index].orderNo,
                          style: TextStyle(fontSize: 10.dw),
                        ))),
                Expanded(
                    flex: 3,
                    child: Container(
                      padding: EdgeInsets.all(2.dw),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: AppColors.grey.shade200, width: 0.5)),
                      child: Text(
                        model[index].orderDate,
                        style: TextStyle(fontSize: 10.dw),
                      ),
                    )),
                Expanded(
                  flex: 2,
                  child: Container(
                    padding: EdgeInsets.all(2.dw),
                    decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.grey.shade200, width: 0.5)),
                    child: Text(
                      model[index].productCode,
                      style: TextStyle(fontSize: 10.dw),
                    ),
                  ),
                ),
                Expanded(
                    flex: 2,
                    child: Container(
                      padding: EdgeInsets.all(2.dw),
                      decoration: BoxDecoration(
                          border: Border.all(
                              color: AppColors.grey.shade200, width: 0.5)),
                      child: Text(
                        model[index].orderQty,
                        style: TextStyle(fontSize: 10.dw),
                      ),
                    )
                ),
                Expanded(
                    flex: 2,
                    child: Container(
                      padding: EdgeInsets.all(2.dw),
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.grey.shade200, width: 0.5)),
                      child: Text(
                        model[index].invoiceQty,
                        style: TextStyle(fontSize: 10.dw),
                      ),
                    ),
                ),
                Expanded(
                    flex: 2,
                    child: Container(
                      padding: EdgeInsets.all(2.dw),
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.grey.shade200, width: 0.5)),
                      child: Text(
                        model[index].balanceQty,
                        style: TextStyle(fontSize: 10.dw),
                      ),
                    )
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  _buildFloatingButtonBody() {
    return BlocConsumer<PendingOrderPdfBloc, PendingOrderPdfState>(
      bloc: pendingOrderPdfBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
            loading: _buildFloatingButtonLoading,
            content: _buildFloatingButtonContent,
            success: _buildFloatingButtonContent,
            failed: (form, __) => _buildFloatingButtonContent(form));
      },
    );
  }

  Widget _buildFloatingButtonLoading(PendingOrderPdfModel model) {
    return const Center();
  }

  Widget _buildFloatingButtonContent(PendingOrderPdfModel model) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          onPressed: () async {
            final url = model.excel_path;
            if (await canLaunchUrl(Uri.parse(url))) {
              await launch(url);
            } else {
              throw 'Could not launch : $url';
            }
          },
          backgroundColor: Colors.green.shade300,
          child: Image.asset(
            "assets/images/download_xls.png",
            scale: 18.dw,
          ),
        ),
        const SizedBox(height: 10,),
        FloatingActionButton(
          onPressed: () async {
            final url = model.pdf_path;
            if (await canLaunchUrl(Uri.parse(url))) {
              await launch(url);
            } else {
              throw 'Could not launch : $url';
            }
          },
          backgroundColor: Colors.red.shade200,
          child: Image.asset(
            "assets/images/download_pdf.png",
            scale: 18.dw,
          ),
        ),
      ],
    );
  }
}

class SearchableEmployeeListNotifier
    extends ValueNotifier<List<EmployeeListModel>> {
  SearchableEmployeeListNotifier(super.value) {
    initialValue = value;
    // print("INITIAL VALUE WAS $value");
  }

  late List<EmployeeListModel> initialValue;

  void filterBasedOn(String query) {
    if (query.isEmpty) {
      value = initialValue;
    } else {
      value = initialValue
          .where((e) => e.name.toLowerCase().startsWith(query))
          .toList();
    }
    notifyListeners();
  }
}
