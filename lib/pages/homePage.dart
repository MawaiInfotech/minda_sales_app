import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/themes/app_colors.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final CarouselController carouselController = CarouselController();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppTopBar(),
      bottomNavigationBar: _buildBottomBar(),
      body: Column(
        children: [_buildBanner(), _buildTiles()],
      ),
    );
  }

  _buildBanner() {
    return Padding(
      padding: EdgeInsets.all(8.0.dw),
      child: CarouselSlider.builder(
        carouselController: carouselController,
        options: CarouselOptions(
            autoPlay: true,
            scrollPhysics: const BouncingScrollPhysics(),
            aspectRatio: 16 / 8,
            viewportFraction: 0.9.dw,
            onPageChanged: (index, reason) {
              setState(() {
                currentIndex = index;
              });
            }),
        itemCount: 3,
        itemBuilder: (BuildContext context, int index, int realIndex) {
          return Card(
            elevation: 5.dw,
            child: Padding(
              padding: EdgeInsets.all(5.0.dw),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  "assets/images/mindaIcon.png",
                  fit: BoxFit.fill,
                  width: double.infinity,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  _buildTiles() {
    return ListView(
      shrinkWrap: true,
      children: [
        _buildButtons("Order"),
        _buildButtons("Catalogue"),
        _buildButtons("Complain"),
        _buildButtons("Feedback"),
        _buildButtons("Newsletter"),
      ],
    );
  }

  _buildButtons(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.dw, horizontal: 30.dw),
      child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(primary: AppColors.orange),
          child: Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.dw),
          )),
    );
  }

  _buildBottomBar(){
    return BottomAppBar(
      color: AppColors.orange,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(onPressed: (){}, icon: Icon(Icons.list_alt)),
          IconButton(onPressed: (){}, icon: Icon(Icons.pending)),
          IconButton(onPressed: (){}, icon: Icon(Icons.favorite)),
        ],
      ),
    );
  }
}
