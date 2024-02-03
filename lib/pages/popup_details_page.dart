import 'package:flutter/material.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

class PopupDetailsPage extends StatefulWidget {
  const PopupDetailsPage({super.key});

  @override
  State<PopupDetailsPage> createState() => _PopupDetailsPageState();
}

class _PopupDetailsPageState extends State<PopupDetailsPage> with SingleTickerProviderStateMixin {

  late TabController _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppTopBar(),
      body: Column(
        children: [
          _buildImage(),
          _buildHeaderText(),
          Text("Click to enlarge",style: TextStyle(fontSize: 12.dw,color: Colors.blue),),
          Padding(
            padding:  EdgeInsets.symmetric(vertical: 10.0.dw,horizontal: 15.dw),
            child: const Row(
              children: [
                Expanded(flex:1,child: Text("Part number")),
                Expanded(flex:2,child: Text("TR-T9120",style: TextStyle(color: Colors.orange),)),
              ],
            ),
          ),
          Padding(
            padding:  EdgeInsets.symmetric(vertical: 10.0.dw,horizontal: 15.dw),
            child: const Row(
              children: [
                Expanded(flex:1,child: Text("Billing Price")),
                Expanded(flex:2,child: Text("INR 65 + GST(per piece)",style: TextStyle(color: Colors.orange),)),
              ],
            ),
          ),
          TabBar(
            unselectedLabelColor: Colors.black,

            labelColor: Colors.black,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.w500
            ),
            tabs: const [
              Tab(
               text: "DETAILS",
              ),
              Tab(
               text: "OTHER",
              )
            ],
            controller: _tabController,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                Padding(
                  padding:  EdgeInsets.all(10.0.dw),
                  child: const Text('Description'),
                ),
                Padding(padding: EdgeInsets.all(10.dw),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Image.asset("assets/images/info.png",scale: 8,),
                        Padding(
                          padding:  EdgeInsets.symmetric(vertical: 8.0.dh),
                          child: const Text("Information"),
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Image.asset("assets/images/media.png",scale: 8,),
                        Padding(
                          padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
                          child: const Text("Media"),
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Image.asset("assets/images/brochure.png",scale: 8,),
                        Padding(
                          padding:  EdgeInsets.symmetric(vertical: 8.0.dw),
                          child: const Text("Brochure"),
                        )
                      ],
                    )
                ],),)
              ],
            ),
          ),
        ],
      ),
    );
  }

  _buildImage(){
    return Padding(
      padding:  EdgeInsets.all(8.0.dw),
      child: Center(child: Image.asset("assets/images/newsletter.png",scale: 2,height: 220.dh,)),
    );
  }

  _buildHeaderText(){
    return Padding(
      padding:  EdgeInsets.all(8.0.dw),
      child: Text("TR-T9120",style: TextStyle(
        fontSize: 22.dw,
        fontWeight: FontWeight.bold
      ),),
    );
  }
}
