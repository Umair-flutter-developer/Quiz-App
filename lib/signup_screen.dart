import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/routenames.dart';

import 'custom.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.white,
      //ROOT COLUMN
      body: Column(
        children: [
          // HERE I AM SHOWING BACKGROUND IMAGE AND GIRL  : PART 1
          Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 40),
                child: Image.asset("assets/background.png"),
              ),
              Image.asset("assets/girl.png"),
            ],
          ),

          //********************* PART 1 FINISHED ****************

          // HERE I AM SHOWING GET STARTED AND REQUIRED DETAILS :PART 2
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    "Get Started",
                    style: TextStyle(
                      fontFamily: "gilory medium",
                      color: Color(0XFF444444),
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  SizedBox(height: 2),
                  Text(
                    "Please enter the required details ",
                    style: TextStyle(
                      fontFamily: "gilory medium",
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF717171),
                    ),
                  ),

                  //********************* PART 2 FINISHED ****************

                  // HERE I AM SHOWING NAME FIELD : PART 3
                  Padding(
                    padding: EdgeInsets.only(right: 70, top:13),
                    child: FieldHeading(name: "Name",),
                  ),

                  CustomTextFiled(
                    prefixIcon: "assets/person.svg",
                    userName: "enter your name",

                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 70, top:20),
                    child: FieldHeading(name: 'Eamil'),
                  ),
                  CustomTextFiled(
                    prefixIcon: "assets/email.svg",
                    userName: "enter your email",

                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 33, top:20),
                    child: FieldHeading(name: 'Password'),
                  ),
                  CustomTextFiled(
                    prefixIcon: "assets/password.svg",
                    userName: "enter a strong password",
                    suffIcon: Icon(Icons.visibility_off , size:19),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 28, top:20),
                    child: FieldHeading(name: 'Confirm Password'),
                  ),
                  CustomTextFiled(
                    prefixIcon: "assets/password.svg",
                    userName: "confirm your password",
                    suffIcon: Icon(Icons.visibility_off , size:19),
                  ),

                  //********************* PART 3 FINISHED ****************

                  // HERE I AM SHOWING TEXT FIELD : PART 4


                  //********************* PART 4 FINISHED ****************

                  InkWell(
                    onTap: (){
                      Navigator.pushNamed(context, RouteNames.homeScreen);
                    },
                      child: Padding(
                        padding:  EdgeInsets.only(top:20),
                        child: CustomContainer(title: "Sign Up"),
                      )),
                  //******************** PART 4 FINISHED
                  SizedBox(height: 37),

                  // HERE I AM SHOWING ALREADY HAVE AN ACCOUNT , log in :PART 5
                  Padding(
                    padding: EdgeInsets.only(right: 40, left: 70),
                    child: Row(
                      children: [
                        Text(
                          "Already have an account.?",
                          style: TextStyle(
                            fontSize: 13,
                            fontFamily: "gilory medium",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFF717171),
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, RouteNames.logIn);
                          },
                          child: Text(
                            "Log in ",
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

                  //******************** PART 5 FINISHED ******************

                  // I AM SHOWING OR :PART 6
                  Padding(
                    padding:  EdgeInsets.only(top:28),
                    child: Text(
                      "or",
                      style: TextStyle(
                        fontSize: 15,
                        fontFamily: "poppins",
                        color: Color(0XFF717171),
                      ),
                    ),
                  ),

                  //******************** PART 6 FINISHED ******************

                  // HERE IA MA SHOWING GOOGLE AND APPLE ICONS :PART7
                  Padding(
                    padding:  EdgeInsets.only(top:45, bottom:30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Color(0XFFF8F8F8),
                          ),
                          margin: EdgeInsets.only(bottom: 15),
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
                                  color: Color(0XFF444444),
                                  fontFamily: "gilory regular",
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          margin: EdgeInsets.only(bottom: 15),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          width: 126,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Color(0XFFF8F8F8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset("assets/apple.svg"),

                              SizedBox(width: 10),
                              Text(
                                "Apple",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0XFF444444),
                                  fontFamily: "gilory regular",
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  //******************** PART 7 FINISHED ********************



                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
