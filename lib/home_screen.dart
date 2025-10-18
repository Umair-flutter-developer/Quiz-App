import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/routenames.dart';

import 'custom.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleSpacing: -8,
       // backgroundColor: Colors.blue,
        title: Container(
          margin: EdgeInsets.only(top:20, ),


          //I AM SHOWING PROFILE IMAGE AND GREETINGS :PART 1
          child: Column(

            // Here I AM SHOWING GOOD MORNING AND SOPHIA
            children: [
              Text("Good Morning",
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                fontFamily: "gilory regular",
                color:Color(0XFF717171),
              ),),
              Text("Hi Sophia!",
              style:TextStyle(
                fontFamily: "gilory medium",
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color:Color(0XFF444444),
              ),),

            ],
          ),
        ),


        iconTheme: IconThemeData(
          color:Color(0XFF6A5AE0),
          size: 26,
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(top:15),

            // HERE I AM SHOWING PROFILE IMAGE
            child: InkWell(
              onTap: (){
                Navigator.pushNamed(context, RouteNames.Profile);
              },
              child: CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage("assets/profile pic.jpg"),
              ),
            ),
          ),
          SizedBox(width:30),
        ],
      ),
      drawer: Drawer(
        child:Container(
          margin:EdgeInsets.only(top:50),
          child: Column(
            children: [
              ListTile(
                leading:SvgPicture.asset("assets/home icon.svg"),
                title:InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, RouteNames.homeScreen);
                  },
                  child: Text("Home",
                  style:TextStyle(
                    fontWeight: FontWeight.w400,
                    fontFamily:"poppins",
                    color:Color(0XFF444444),
                    fontSize: 14,
                  ),),
                ),
              ),


              ListTile(
                leading:SvgPicture.asset("assets/test.svg"),
                title:InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, RouteNames.examSimulationOne);
                  },
                  child: Text("Exam Simulation",
                    style:TextStyle(
                      fontWeight: FontWeight.w400,
                      fontFamily:"poppins",
                      color:Color(0XFF444444),
                      fontSize: 14,
                    ),),
                ),
              ),

              ListTile(
                leading:SvgPicture.asset("assets/profile.svg"),
                title:InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, RouteNames.Profile);
                  },
                  child: Text("Profile",
                    style:TextStyle(
                      fontWeight: FontWeight.w400,
                      fontFamily:"poppins",
                      color:Color(0XFF444444),
                      fontSize: 14,
                    ),),
                ),
              ),
            ],
          ),
        ),
      ),

      //************************* PART 1 FINISHED **************************

      // HERE I AM SHOWING CONTAINER AND INFO :PART 2


        //ROOT COLUMN

      body:Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color:Color(0XFFFFD3DC),
              borderRadius: BorderRadius.circular(30),
            ),
            margin:EdgeInsets.only(top:30, left:15, right:10),
            child: Stack(
              children: [
                Container(
                  width:327,
                  height:84,
                ),

                Padding(
                  padding: EdgeInsets.only(top:16,
                  left:24.36),
                  child: Text("Recent Quiz",
                  style: TextStyle(
                    fontFamily: "gilory regular",
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.deepPurpleAccent.withOpacity(0.6),
                  ),),
                ),


                Padding(
                  padding:  EdgeInsets.only(top:44, left:24.36),
                  child: Text("A Basic Quiz",
                    style: TextStyle(
                      fontFamily: "gilory medium",
                      fontSize: 14.5,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF6A5AE0),
                    ),),
                ),


                Padding(
                  padding:  EdgeInsets.only(top:16, left:255),
                  child: Container(
                    decoration: BoxDecoration(
                        color:Color(0XFFFF8FA2),
                      borderRadius: BorderRadius.circular(30)
                    ),
                    width:48,
                    height:48,
                    child: Center(child:Text("65%",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      fontFamily: "gilory medium",
                      color: Color(0XFFFFFFFF),
                    ),),),
                  ),
                ),
              ],
            ),


          ),

            //************************* PART 2 FINISHED **************************


          SizedBox(height:40),
            // HERE I AM SHOWING PERCENTAGE OF EVERY MODULE


          // MODULE 1

          InkWell(
            onTap: (){

              Navigator.pushNamed(context, RouteNames.moduleOne);
            },
              child: CustomModuleProgress(svgPath: "assets/module 1.svg",)),


          // MODULE 2

          InkWell(
              onTap:(){
                Navigator.pushNamed(context, RouteNames.moduleTwo);
              },child: CustomModuleProgress(svgPath: "assets/module 2.svg")),


          // MODULE 3

          InkWell(
              onTap:(){
                Navigator.pushNamed(context, RouteNames.moduleThree);
              },
              child: CustomModuleProgress(svgPath: "assets/module 3.svg",)),

          SizedBox(height:50),
          

        ],
      )


      );
  }
}
