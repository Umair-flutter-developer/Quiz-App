import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';

class ChangePasswordTwo extends StatefulWidget {
  const ChangePasswordTwo({super.key});

  @override
  State<ChangePasswordTwo> createState() => _ChangePasswordTwoState();
}

class _ChangePasswordTwoState extends State<ChangePasswordTwo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:SafeArea(

        //ROOT COLUMN

        child: Column(
          children: [

            //HERE I AM SHOWING BACK ICON AND CHANGE YOUR PASSWORD  :PART 1

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding:  EdgeInsets.only(top:30, left:2),
                  child: InkWell(
                    onTap:(){
                      Navigator.pop(context);
                    },
                      child: SvgPicture.asset("assets/back.svg")),
                ),
                Padding(
                  padding:  EdgeInsets.only(top:33, right:33),
                  child: Text("Change Your Password",
                    style:TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      fontFamily: "gilory medium",
                      color:Color(0XFF444444),
                    ),),
                ),
              ],
            ),


            //****************** PART 1 FINISHED ********************


            // HERE I AM SHOWING PIC OF PASSWORD LOCK

            Image.asset("assets/change passsword.png"),

            // ******************* PART 2 FINISHED *****************


            // HERE I AM SHOWING PASSWORD CHANGED SUCCESSFULLY : PART 3

            Text(" Password Changed Successfully",
            style:TextStyle(
              fontSize: 18,
              fontFamily: "gilory medium",
              fontWeight: FontWeight.w400,
              color:Color(0XFF444444),
            )),

            // ******************* PART 3 FINISHED *****************

            SizedBox(
              height:2,
            ),
            /*HERE I AM SHOWING YOUR PASSWORD CHANGES SUCCESSFULLY AND LOG IN AGAIN

             */

            Text("Your Password Changed Successfully .\nPlease ! log into your account again. ",
            style:TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12,
              fontFamily: "poppins",
                color:Color(0XFF717171),
            ),),


            // ******************* PART 4 FINISHED *****************


            // HERE I AM SHOWING NEXT CONTAINER AGAIN

            Padding(
              padding:  EdgeInsets.only(top:190),
              child: InkWell(
                onTap:(){
                  print("hello");
                  setState(() {

                  });
                  Navigator.pushNamed(context, RouteNames.logIn);
                },
                  child: CustomContainer(title: "OK")),
            )

          ],
        ),
      ),
    );
  }
}
