import"package:flutter/material.dart";
import "package:flutter_svg/svg.dart";
import "package:pin_code_fields/pin_code_fields.dart";
import "package:quiz_app/custom.dart";
import "package:quiz_app/routenames.dart";

class ForgotPasswordTwo extends StatelessWidget {
  const ForgotPasswordTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,

      // ROOT COLUMN

      body:SafeArea(
        child: Column(
          children: [




            // HERE I AM SHOWING BACK BUTTON AND PASSWORD CONFIRMATION : PART 1

            Padding(
              padding:  EdgeInsets.only(top:30, right:70),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Padding(
                    padding:  EdgeInsets.only(right:20),
                    child: InkWell(
                        onTap:(){
                          Navigator.pop(context);
                        },
                        child: SvgPicture.asset("assets/back.svg")),
                  ),
                  Text("Email Confirmation",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color:Color(0XFF444444),
                        fontFamily: "gilory medium"
                    ),),
                ],
              ),
            ),



            // *************** PART 1 FINISHED *************************
            
            
            // HERE I AM SHOWING PIN CODE FIELDS : PART 2

            Padding(
              padding:  EdgeInsets.only(top:230, right:20, left:20),
              child: PinCodeTextField(
                appContext :context,
                length:6,
                keyboardType: TextInputType.number,
                cursorColor: Colors.black87,
                animationType: AnimationType.slide,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(10),
                  activeColor: Colors.deepPurpleAccent,
                  inactiveColor: Colors.red,
                  selectedColor: Colors.amber,
                  fieldHeight: 65,
                  fieldWidth: 50,
                  fieldOuterPadding: EdgeInsets.zero,
                ),
              ),
            ),

            // ********************** PART 2 FINISHED ****************



            // HERE I AM SHOWING DID NOT GET PASSWORD .? SEND AGAIN : PART 3

            Padding(
              padding:  EdgeInsets.only(right:20, ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Didn't get password.?",
                  style: TextStyle(
                    fontFamily: "gilory medium",
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color:Color(0XFF444444),
                  ),),
                  Text("send again",
                    style: TextStyle(
                      fontFamily: "gilory regular",
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color:Color(0XFF6A5AE0),
                    ),),
                ],
              ),
            ),


            // *************** PART 3 FINISHED *************************
            
            
            // HERE I AM SHOWING SUBMIT CONTAINER : PART  4
            
            Padding(
              padding:  EdgeInsets.only(top:30),
              child: InkWell(
                  onTap:(){
                    Navigator.pushNamed(context, RouteNames.forgotPasswordThree);
                  },
                  child: CustomContainer(title: "Submit")),
            )
          ],
        ),
      ),
    );
  }
}
