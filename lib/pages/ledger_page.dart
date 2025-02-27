import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/ledger_bloc.dart';
import 'package:minda_sales/model/ledger_model.dart';
import 'package:minda_sales/services/homepage_service.dart';
import 'package:minda_sales/state/ledger_state.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class LedgerPage extends StatefulWidget {
  const LedgerPage({super.key});

  @override
  State<LedgerPage> createState() => _LedgerPageState();
}

class _LedgerPageState extends State<LedgerPage> {
  late LedgerBloc ledgerBloc;
  late HomePageService homePageService;

  @override
  void initState() {
    super.initState();
    homePageService = Provider.of<HomePageService>(context, listen: false);
    ledgerBloc = LedgerBloc(homePageService);
    ledgerBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Ledger"),
      body: _buildBody(),
    );
  }

  _buildBody() {
    return BlocConsumer<LedgerBloc, LedgerState>(
      bloc: ledgerBloc,
      listener: (_, state) {},
      builder: (_, state) {
        return state.when(
          loading: _buildLoading,
          content: _buildContent,
          success: _buildContent,
          failed: (form, __) => _buildContent(form),
        );
      },
    );
  }

  Widget _buildLoading(List<LedgerModel> model) {
    return const Center(child: CircularProgressIndicator());
  }

  Widget _buildContent(List<LedgerModel> model) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: ListView.builder(
        itemCount: model.length,
        itemBuilder: (context, index) {
          final ledger = model[index];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: 2,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Emp Code Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    ledger.empCode,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Employee Name
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      ledger.empName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                // Download Button
                GestureDetector(
                  onTap: () async {
                    final url = ledger.file;
                    if (await canLaunchUrl(Uri.parse(url))) {
                      await launch(url);
                    } else {
                      throw 'Could not launch : $url';
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.4),
                          blurRadius: 6,
                          spreadRadius: 1,
                          offset: const Offset(0, 3),
                        )
                      ],
                    ),
                    child: const Icon(Icons.download, color: AppColors.white, size: 18),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
