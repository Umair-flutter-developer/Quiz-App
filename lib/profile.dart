import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';


class Profile extends StatelessWidget {
  const Profile({super.key});





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(

        //ROOT COLUMN

          child: Column(
              children: [

                //HERE I AM SHOWING BACK BUTTON AND PROFILE :PART 1

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(top: 30, left: 0, right: 85),
                      child: InkWell(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: SvgPicture.asset("assets/back.svg")),
                    ),


                    Padding(
                      padding: EdgeInsets.only(top: 33, right: 135),
                      child: Text("Profile",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            fontFamily: "gilory medium",
                            color: Color(0XFF444444),
                          )),
                    ),
                  ],
                ),

                //***********************  PART 1 FINISHED  *******************


                // HERE I AM SHOWING PROFILE IMAGE AND EDIT PROFILE LOGO :PART 2

                Stack(
                  children: [

                    Padding(
                      padding: EdgeInsets.only(top: 4, right: 5),
                      child: CircleAvatar(
                        radius: 75,
                        backgroundImage: AssetImage("assets/profile pic.jpg"),
                      ),
                    ),

                    Padding(
                      padding: EdgeInsets.only(top: 112, left: 108),
                      child: SvgPicture.asset("assets/edit profile.svg"),
                    )
                  ],
                ),

                //***********************  PART 2 FINISHED  *******************

                SizedBox(
                  height: 40,
                ),

                // HERE I AM SHOWING NAME AND ITS FIELD : PART 3

                Padding(
                  padding: EdgeInsets.only(right: 270),
                  child: Text("Name",
                    style: TextStyle(
                      height: 0.1,
                      fontSize: 13,
                      fontFamily: "gilory medium",
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF717171),
                    ),),
                ),

                CustomTextFiled(

                  prefixIcon: "assets/person.svg", userName: "Litahan",),

                //***********************  PART 3 FINISHED  *******************


                SizedBox(height: 25),

                // HERE I AM SHOWING EMAIL AND ITS FIELD

                Padding(
                  padding: EdgeInsets.only(right: 273,),
                  child: Text("Email",
                    style: TextStyle(
                      height: 0.1,
                      fontSize: 13,
                      fontFamily: "gilory medium",
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF717171),
                    ),),
                ),


                CustomTextFiled(
                  prefixIcon: "assets/email.svg",
                  userName: "litahan@gmail.com",),

                //***********************  PART 4 FINISHED  *******************
                SizedBox(height: 25),

                // HERE I AM SHOWING CHANGE PASSWORD AND ITS FIELD : PART 5

                Padding(
                  padding: EdgeInsets.only(right: 177),
                  child: Text("Change Password",
                    style: TextStyle(
                      height: 0.1,
                      fontWeight: FontWeight.w400,
                      fontFamily: "gilory medium",
                      fontSize: 13,
                      color: Color(0XFF717171),
                    ),),
                ),


                CustomTextFiled(
                    showChange: true,
                    prefixIcon: "assets/password.svg", userName: "12345678"),


              ])),
    );
  }


}
