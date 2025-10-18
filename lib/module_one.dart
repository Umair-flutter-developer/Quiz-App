import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/routenames.dart';

class ModuleOne extends StatelessWidget {
  const ModuleOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // ROOT COLUMN
        child: Column(
          children: [
            //HERE I AM SHOWING BACK ICON AND MODULE NO :PART 1
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 15, left: 20),
                  child: InkWell(
                      onTap:(){
                        Navigator.pop(context, );
                      },
                      child: SvgPicture.asset("assets/back.svg")),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 15, left: 100),
                  child: Text(
                    "Module 1",
                    style: TextStyle(
                      fontFamily: "gilory medium",
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF444444),
                    ),
                  ),
                ),
              ],
            ),

            //  ************************ PART 1 FINISHED ********************

            // HERE I AM SHOWING INFO CONTAINER :PART 2
            Padding(
              padding: EdgeInsets.only(top: 30, left: 15),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Color(0XFF6A5AE0),
                    ),
                    width: 327,
                    height: 101,
                  ),

                  //ROW NO 1
                  Padding(
                    padding: EdgeInsets.only(top: 10, right: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SvgPicture.asset("assets/Icon (3).svg"),
                        SvgPicture.asset("assets/Icon (1).svg"),
                        SvgPicture.asset("assets/Icon (2).svg"),

                      ],
                    ),
                  ),

                  //ROW NO 2
                  Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          "Points",
                          style: TextStyle(
                            fontFamily: "gilory regular",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFFFFFFFF),
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "Topics",
                          style: TextStyle(
                            fontFamily: "gilory regular",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFFFFFFFF),
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "Complete",
                          style: TextStyle(
                            fontFamily: "gilory regular",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFFFFFFFF),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  //ROW NO 3
                  Padding(
                    padding: EdgeInsets.only(top: 70, right: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          "18/20",
                          style: TextStyle(
                            fontFamily: "gilory bold",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFFFFFFFF),
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "04",
                          style: TextStyle(
                            fontFamily: "gilory bold",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFFFFFFFF),
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "02",
                          style: TextStyle(
                            fontFamily: "gilory bold",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFFFFFFFF),
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),



            //  ************************ PART 2 FINISHED ********************


            //HERE I AM SHOWING ALL TOPIC  : PART 3

            SizedBox(
              height:140,
              child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     SizedBox(
                         width:165,
                         child: InkWell(
                             onTap:(){
                               Navigator.pushNamed(context, RouteNames.topicOne);
                             },
                             child: SvgPicture.asset("assets/tp1.svg"))) ,
                      SizedBox(
                          width:165,
                          child: InkWell(
                              onTap:(){
                                Navigator.pushNamed(context, RouteNames.topicTwo);
                              },
                              child: SvgPicture.asset("assets/topic 2.svg"))) ,
                    ]
                  ),
            ),

            



            SizedBox(
              height:130,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                    children: [
                      SizedBox(
                          width:165,
                          child: InkWell(
                              onTap:(){
                                Navigator.pushNamed(context, RouteNames.topicThree);
                              },
                              child: SvgPicture.asset("assets/topic 3.svg"))) ,
                      SizedBox(
                        width:165,
                          child: InkWell(
                              onTap:(){
                                Navigator.pushNamed(context, RouteNames.topicFour);
                              },
                              child: SvgPicture.asset("assets/TP NO 4.svg"))) ,
                    ]
                ),
              ),
            ),


          ],
        ),
      ),
    );
  }
}
