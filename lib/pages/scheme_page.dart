import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minda_sales/bloc/scheme_bloc.dart';
import 'package:minda_sales/model/scheme_model.dart';
import 'package:minda_sales/services/product_service.dart';
import 'package:minda_sales/state/scheme_state.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:provider/provider.dart';

class SchemePage extends StatefulWidget {
  const SchemePage({super.key});

  @override
  State<SchemePage> createState() => _SchemePageState();
}

class _SchemePageState extends State<SchemePage> {
  late ProductService productService;
  late SchemeBloc schemeBloc;

  @override
  void initState() {
    super.initState();
    productService = Provider.of<ProductService>(context, listen: false);
    schemeBloc = SchemeBloc(productService);
    schemeBloc.init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar("Schemes"),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    return BlocConsumer<SchemeBloc, SchemeState>(
      bloc: schemeBloc,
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

  Widget _buildLoading(List<SchemeModel> model) {
    return const Center(
      child: CircularProgressIndicator(color: Colors.blueAccent),
    );
  }

  Widget _buildContent(List<SchemeModel> model) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: model.length,
      physics: const BouncingScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(model[index]),
                const Divider(color: Colors.grey, height: 24),
                _buildDetailsRow("Product ID", model[index].prodId),
                const SizedBox(height: 8),
                _buildDetailsRow("From Date", model[index].fromDate),
                const SizedBox(height: 8),
                _buildDetailsRow("To Date", model[index].toDate),
                const SizedBox(height: 8),
                _buildDetailsRow("Remark", model[index].remark),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(SchemeModel model) {
    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.blueAccent.withOpacity(0.1),
          child: Text(
            model.schemeName.substring(0, 1),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueAccent),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            model.schemeName,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsRow(String label, String value) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, color: Colors.black54, fontWeight: FontWeight.w500),
          ),
        ),
        Expanded(
          flex: 5,
          child: Text(
            value,
            style: const TextStyle(fontSize: 14, color: Colors.black87, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
