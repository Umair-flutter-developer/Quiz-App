import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';

class ExamSimulationOne extends StatelessWidget {
   ExamSimulationOne({super.key});




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // ROOT COLUMN

      body:SafeArea(
        child: Column(
          children: [

            // HERE I AM SHOWING BACK BUTTON AND EXAM SIMULATION : PART 1

            Row(
              children: [
                Padding(
                  padding:  EdgeInsets.only(left:20, top:26,),
                  child: InkWell(
                      onTap:(){
                        Navigator.pop(context);
                      },child: SvgPicture.asset("assets/back.svg")),
                ),
                Padding(
                  padding:  EdgeInsets.only(left:65,top:29),
                  child: Text("Exam Simulation",
                    style:TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 17,
                      fontFamily: "gilory medium",
                      color:Color(0XFF444444),
                    ),),
                ),
              ],
            ),

            // ********************* PART 1 FINISHED  ********************

            // HERE I AM SHOWING EXAM SIMULATION INFO CONTAINER : PART 2


            // CONTAINER

            Stack(
              children: [
                Padding(
                  padding:  EdgeInsets.only(top:30),
                  child: Container(
                    decoration: BoxDecoration(
                      color:Color(0XFF6A5AE0),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    width:327,
                    height:101,
                  ),
                ),


                // SIMULATION EXAM

                Padding(
                  padding:  EdgeInsets.only(top:46, left:25),
                  child: Text("Simulation Exam",
                  style: TextStyle(
                    fontFamily: "gilory bold",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color:Color(0XFFFFFFFF),
                  ),),
                ),

                // YOUR SUCCESS PATH STARTS HERE

                Padding(
                  padding:  EdgeInsets.only(top:70, left:13),
                  child: Text(""" " Your Path to Success \n    Starts Here " """,
                  style: TextStyle(
                    fontSize: 16,
                      fontFamily: "gilory regular",
                      fontWeight: FontWeight.w400,
                      color:Color(0XFFFFFFFF),
                  ),
                  ),
                ),
                
                
                //DIVIDER
                
                Padding(
                  padding:  EdgeInsets.only(top:50, left:235),
                  child: SvgPicture.asset("assets/Divider.svg"),
                ),

                // Star

                Padding(
                  padding:  EdgeInsets.only(top:46, left :275),
                  child: SvgPicture.asset("assets/Icon (3).svg"),
                ),

                // POINTS

                Padding(
                  padding:  EdgeInsets.only(top:75, left:265),
                  child: Text("Points",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    fontFamily: "gilory regular",
                    color:Color(0XFFFFFFFF),
                  ),),
                ),

                Padding(
                  padding:  EdgeInsets.only(top:100, left:265),
                  child: Text("18/20",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: "gilory bold",
                      color:Color(0XFFFFFFFF),
                    ),
                  ),
                ),
              ],
            ),

            // ********************* PART 2 FINISHED  ********************

            //HERE I AM SHOWING READ BEFORE STARTING EXAM

            Padding(
              padding: EdgeInsets.only(top:25, right:120),
              child: Text("Read before starting exam ",
              style: TextStyle(
                fontFamily: "gilory bold",
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color:Color(0XFF717171),
              ),),
            ),


            // **********************8 PART 3 FINISHED ******************

            SizedBox(height:10),

            // HERE I AM SHOWING INSTRUCTIONS : PART 4

            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 22),
              child: Text("Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of classical Latin literature from 45 BC, making it over 2000 years old. Richard McClintock, a Latin professor at Hampden-Sydney College in Virginia, looked up one of the more obscure Latin words, consectetur, from a Lorem Ipsum passage, and going through the cites of the word in classical literature, discovered the undoubtable source. Lorem Ipsum comes from sections 1.10.32 and 1.10.33 of de Finibus Bonorum et MalorumThe Extremes of Good and Evil) by Cicero, written in 45 BC. This book is a treatise on the theory of ethics, very popular during the Renaissance. The first line of Lorem Ipsum, Lorem ipsum dolor sit amet..",
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w400,
                  fontFamily: "gilory regular",
                  color:Color(0XFF717171),
                ),
                ),
            ),

            // **********************8 PART 4 FINISHED ******************

            SizedBox(height:45),
            
            // HERE I AM SHOWING START SIMULATION EXAM : PART 5
            
            InkWell(
                onTap:(){
                  Navigator.pushNamed(context, RouteNames.examSimulationTwo);
                },child: CustomContainer(title: "Start Simulation Exam"))
            
          ],
        ),
      ),
    );
  }
}
