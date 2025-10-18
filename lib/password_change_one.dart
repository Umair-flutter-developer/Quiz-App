import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';


class PasswordChangeOne extends StatelessWidget {
  const PasswordChangeOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:SafeArea(

        //ROOT COLUMN
        child: Column(
          children: [

            // HERE I AM SHOWING BACK ICON AND CHANGE YOUR PASSWORD : PART 1

            Row(
              children: [
                Padding(
                  padding:  EdgeInsets.only(top:30, left:30),
                  child: InkWell(
                    onTap:(){
                      Navigator.pop(context,);
                    },
                      child: SvgPicture.asset("assets/back.svg")),
                ),
                Padding(
                  padding:  EdgeInsets.only(top:33, left:30),
                  child: Text("Change Your Password",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: "gilory medium",
                      color:Color(0XFF444444),
                    ),),
                ),

                ],),

                // ********************** PART 1 FINISHED *******************

            Padding(
              padding:  EdgeInsets.only(top:0),
              child: Image.asset("assets/change passsword.png"),
            ),

            // ********************** PART 2 FINISHED *******************


            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // HERE I AM SHOWING OLD PASSWORD TEXT FIELD : PART 3

                    Padding(
                      padding:  EdgeInsets.only(right:190),
                      child: Text("Old Password",
                        style:TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          fontFamily: "gilory medium",
                          color:Color(0XFF717171),
                        ),),
                    ),


                    CustomTextFiled(prefixIcon: "assets/password.svg", userName: "enter your old password", suffIcon: Icon(Icons.visibility_off ,size:19),),


                    // ********************** PART 3 FINISHED *******************


                    //HERE I AM SHOWING NEW PASSWORD SCREEN :PART 4

                    Padding(
                      padding:  EdgeInsets.only(right:190, top:15),
                      child: Text("New Password",
                        style:TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          fontFamily: "gilory medium",
                          color:Color(0XFF717171),
                        ),),
                    ),

                    CustomTextFiled(prefixIcon: "assets/password.svg", userName: "strong password suggested", suffIcon: Icon(Icons.visibility_off, size:19),),

                    // ********************** PART 4 FINISHED *******************


                    // HERE I AM SHOWING CONFIRM NEW PASSWORD :PART 5

                    Padding(
                      padding:  EdgeInsets.only(top:15, right:120),
                      child: Text("Confirm New Password",
                        style:TextStyle(
                          fontFamily: "gilory medium",
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color:Color(0XFF717171),
                        ),),
                    ),


                    CustomTextFiled(prefixIcon: "assets/password.svg", userName: "confirm new password", suffIcon: Icon(Icons.visibility_off, size:19),),

                    // ********************** PART 5 FINISHED *******************


                    // HERE I AM SHOWING CHANGE PASSWORD CONTAINER : PART 6

                    Padding(
                      padding:  EdgeInsets.only(top:15, bottom:30),
                      child: InkWell(
                          onTap:(){
                            Navigator.pushNamed(context, RouteNames.passwordReset );
                          },child: CustomContainer(title: "Change Password")),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
