import 'package:flutter/material.dart';
import 'package:minda_sales/themes/app_colors.dart';
import 'package:minda_sales/utils/screen_size_config.dart';
import 'package:minda_sales/widgets/app_top_bar.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {

  List date = [
    "Sat, 23 Mar",
    "Mon, 25 Mar",
    "Tue, 9 Apr",
    "Fri, 12 Apr",
    "Wed, 17 Apr",
  ];

  List topic = [
    "Personality Development",
    "Legal Farming",
    "Invoice Information",
    "Reactive Programming",
    "Internet Of Things",
  ];

  List images = [
    "https://fosterdevelopment.org/wp-content/uploads/2023/02/Superacion_Personal_746x419_EN.jpg",
    "https://www.english-pro.in/wp-content/uploads/2021/07/personality-development-course-in-chandigarh-1080x400.jpg",
    "https://distributedsystemsauthority.com/wp-content/uploads/2019/09/reactor_Rx-1024x638.jpg",
    "https://fosterdevelopment.org/wp-content/uploads/2023/02/Superacion_Personal_746x419_EN.jpg",
    "https://fosterdevelopment.org/wp-content/uploads/2023/02/Superacion_Personal_746x419_EN.jpg",
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTopBar("Upcoming Events"),
      body: Container(
        color: AppColors.grey.shade100,
        padding: EdgeInsets.all(15.dw),
        child: ListView.builder(
          itemCount: date.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding:  EdgeInsets.symmetric(vertical: 15.dw),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(date[index],style: TextStyle(fontSize: 20.dw,fontWeight: FontWeight.w600),),
                  SizedBox(height: 10.dh,),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.red,
                      borderRadius: BorderRadius.circular(20.dw),
                    ),
                    child: Card(
                      margin: EdgeInsets.only(left: 3.dw),
                      color: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.dw)
                      ),
                      child: Padding(
                        padding:  EdgeInsets.only(bottom: 18.dh),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 140.dh,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20.dw),
                                  topRight: Radius.circular(16.dw),
                                ),
                                image: DecorationImage(
                                  image: NetworkImage
                                    (images[index],),
                                  fit: BoxFit.fill
                                ),
                              ),
                            ),
                            SizedBox(height: 20.dh,),
                            Padding(
                              padding:  EdgeInsets.symmetric(horizontal: 15.dw),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(topic[index],style: TextStyle(fontSize: 18.dw,fontWeight: FontWeight.w600),),
                                  SizedBox(height: 5.dh,),
                                  Text("10.00 - 11.00,",style: TextStyle(fontSize: 14.dw,color: AppColors.grey.shade700),),
                                  SizedBox(height: 5.dh,),
                                  Text("@ Sec 15, Noida",style: TextStyle(fontSize: 14.dw,color: AppColors.grey.shade700),),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            );
          },),
      ),
    );
  }
}
