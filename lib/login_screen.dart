import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quiz_app/password_reset.dart';
import 'package:quiz_app/routenames.dart';

import 'custom.dart';

class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // ROOT COLUMN
      body: Column(
        children: [
          // HERE I AM SHOWING BACKGROUND IMAGE AND GIRL : PART 1
          Stack(
            children: [
              Container(
                margin: EdgeInsets.only(top: 40),
                child: Image.asset("assets/background.png"),
              ),
              Image.asset("assets/girl.png"),
            ],
          ),

          //*********************** PART 1 FINISHED *******************
          SizedBox(height: 20),

          // SCROLLABLE PART OF THE UI
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // HERE I AM SHOWING WELCOME :PART 2
                  Text(
                    "Hi, WelCome Back! 👋",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      fontFamily: "gilory medioum",
                      color: Color(0XFF444444),
                    ),
                  ),

                  Padding(
                    padding:  EdgeInsets.only(right:25),
                    child: Text(
                      "Hello again, you 've been missed",
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w400,
                        fontFamily: "gilory regular",
                        color: Color(0XFF717171),
                      ),
                    ),
                  ),

                  //*********************** PART 2 FINISHED *******************
                  SizedBox(height: 40),
                  // HeERE I AM SHOWING EMAIL AND PASSWORD TEXT FIELD :PART 3
                  Padding(
                    padding: EdgeInsets.only(right: 280),
                    child: Text(
                      "Email",
                      // textAlign: TextAlign.start,
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 13,
                        fontFamily: "gilory medium",
                        color: Color(0XFF717171),
                        height: 0.4,
                      ),
                    ),
                  ),

                  CustomTextFiled(
                    prefixIcon: "assets/email.svg",
                    userName: "enter your email",


                  ),

                  SizedBox(height: 20),

                  Padding(
                    padding: EdgeInsets.only(right: 243),
                    child: Text(
                      "Password",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        fontFamily: "gilory medium",
                        color: Color(0XFF717171),
                        height: 0.4,
                      ),
                    ),
                  ),

                  CustomTextFiled(


                    prefixIcon: "assets/password.svg",
                    userName: "enter your password",
                    showChange: true,

                  ),

                  //*********************** PART 3 FINISHED *******************
                  SizedBox(height: 3),

                  // HERE I AM SHOWING FORGOT PASSWORD :PART 4
                  Container(
                    margin: EdgeInsets.only(left: 195),
                    child: InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, RouteNames.forgotPasswordOne);
                      },
                      child: Text(
                        "Forgot Password.?",
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: 13.2,
                          fontFamily: "gilory medium",
                          color: Color(0XFF717171),
                        ),
                      ),
                    ),
                  ),

                  //*********************** PART 4 FINISHED *******************

                  // HERE I AM SHOWING LOG IN CONTAINER :PART 5
                  InkWell(
                    onTap:(){

                      Navigator.pushNamed(context, RouteNames.homeScreen);
                    },
                      child: Padding(
                        padding:  EdgeInsets.only(top:30),
                        child: CustomContainer(title: "Log In"),
                      )),

                  //*********************** PART 5 FINISHED *******************
                  SizedBox(height: 20),

                  // HERE I AM SHOWING ALREADY HAVE AN ACCOUNT , SIGN IN :PART 6
                  Container(
                    margin: EdgeInsets.only(bottom: 40, top:22),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account.?",
                          style: TextStyle(
                            fontFamily: "gilory medium",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFF717171),
                            fontSize: 13,
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(
                              context, RouteNames.signUpScreen
                            );
                          },
                          child: Text(
                            "Sign Up",
                            style: TextStyle(
                              fontSize: 14,
                              fontFamily: "gilory medium",
                              fontWeight: FontWeight.w400,
                              color: Color(0XFF6A5AE0),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  //***************** PART 6 FINISHED*************

                  // HERE I AM SHOWING OR WORD : PART 7
                  Text(
                    "Or",
                    style: TextStyle(
                      height: 0.5,
                      fontWeight: FontWeight.w400,
                      fontFamily: "poppins ",
                      color: Color(0XFF717171),
                    ),
                  ),

                  //*********************** PART 7 FINISHED *******************
                  SizedBox(height: 30),
                  // I AM SHOWING GOOGLE AND APPLE LOGO
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //CONTAINER # 1
                      Container(
                        decoration:BoxDecoration(
                          color: Color(0XFFF8F8F8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: EdgeInsets.only(bottom: 35),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        width: 126,
                        height: 56,
                        child: Row(
                          children: [
                            SvgPicture.asset("assets/google.svg"),
                            SizedBox(width: 10),
                            Text(
                              "Google",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "gilory regular",
                                fontWeight: FontWeight.w400,
                                color: Color(0XFF444444),
                              ),
                            ),
                          ],
                        ),
                      ),

                      //CONTAINER # 2
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0XFFF8F8F8),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: EdgeInsets.only(bottom: 35),
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        width: 126,
                        height: 56,
                        child: Row(
                          children: [
                            SvgPicture.asset("assets/apple.svg"),
                            SizedBox(width: 10),
                            Text(
                              "Apple",
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: "gilory regular",
                                fontWeight: FontWeight.w400,
                                color: Color(0XFF444444),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              //*********************** PART 6 FINISHED *******************
            ),
          ),
        ],
      ),
    );
  }
}
