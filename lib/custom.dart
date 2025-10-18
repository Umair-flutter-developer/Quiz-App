import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quiz_app/routenames.dart';


// CUSTOM WIDGET 1
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import "package:quiz_app/routenames.dart" ;

class CustomTextFiled extends StatefulWidget {
  final String prefixIcon;
  final String userName;
  final Widget? suffIcon;
  bool showPassword;
  bool showIcon;
  final bool showChange;

  CustomTextFiled({
    super.key,
    required this.prefixIcon,
    required this.userName,
    this.suffIcon,
    this.showChange = false,
    this.showPassword = true,
    this.showIcon = false,
  });

  @override
  State<CustomTextFiled> createState() => _CustomTextFiledState();
}

class _CustomTextFiledState extends State<CustomTextFiled> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 9, right: 13, left: 13),
      child: TextFormField(
        obscureText: widget.showPassword,
        decoration: InputDecoration(
          // ✅ FIXED SUFFIX ICON LOGIC
          suffixIcon: widget.showChange
              ? Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 0),
                child: Text(
                  "",
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    fontFamily: "gilory medium",
                    color: Color(0XFF717171),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  Navigator.pushNamed(
                      context, RouteNames.passwordChangeOne);
                },
                child: const Padding(
                  padding: EdgeInsets.only(top: 1, right: 15),
                  child: Text(
                    "Change",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontFamily: "gilory medium",
                      fontSize: 13,
                      color: Color(0XFF6A5AE0),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  setState(() {
                    widget.showPassword = !widget.showPassword;
                    widget.showIcon = !widget.showIcon;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Icon(
                    widget.showIcon
                        ? Icons.visibility
                        : Icons.visibility_off,
                    size: 19,
                  ),
                ),
              ),
            ],
          )
              : (widget.prefixIcon == "assets/password.svg" || widget.prefixIcon == "assets/email.svg"
          )
              ? InkWell(
            onTap: () {
              setState(() {
                widget.showPassword = !widget.showPassword;
                widget.showIcon = !widget.showIcon;
              });
            },
            child: Icon(
              widget.showIcon
                  ? Icons.visibility
                  : Icons.visibility_off,
              size: 19,
            ),
          )
              : const SizedBox.shrink(),

          //  REST OF DECORATION
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Colors.white),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: Colors.white),
          ),
          fillColor: const Color(0XFFF8F8F8),
          filled: true,

          prefixIcon: Container(
            margin: const EdgeInsets.only(left: 6),
            padding: const EdgeInsets.all(11),
            child: SvgPicture.asset(
              widget.prefixIcon,
              fit: BoxFit.cover,
            ),
          ),
          hintText: widget.userName,
          hintStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Color(0XFF717171),
          ),
        ),
      ),
    );
  }
}



// CUSTOM WIDGET 2
class FieldHeading extends StatelessWidget {
  String name;
  FieldHeading ({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(right:212,),
      child: Text(name,
        style:TextStyle(
          height:0.1,
          fontSize: 12,
          fontFamily: "gilory medium"
        ),),
    );

  }
}

// CUSTOM WIDGET 3
class CustomContainer extends StatelessWidget {
  String title;
   CustomContainer({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 13, right: 14, left: 11),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0XFF6A5AE0),
          borderRadius: BorderRadius.circular(30),
        ),
        width: 310,
        height: 57,
        child: Center(
          child: Text(title,
            style: TextStyle(
              color: Color(0XFFFFFFFF),
              fontSize: 18,
              fontFamily: "gilory medium",
            ),
          ),
        ),
      ),
    );
  }
}

//Custom widget 4

class CustomModuleProgress extends StatelessWidget {
  String svgPath;
   CustomModuleProgress({super.key, required this.svgPath});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Stack(
        children: [

          // I AM SHOWING CONTAINER
          Container(
            decoration: BoxDecoration(
              color:Color(0XFFFAFAFA),
              borderRadius: BorderRadius.circular(16),
            ),
            width:342,
            height:67,
          ),

          // MODULE NO

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SvgPicture.asset(svgPath),
          ),

          // progress

          Padding(
            padding:  EdgeInsets.only(top:45, left:75,),
            child: SvgPicture.asset("assets/progress.svg"),
          ),


          // MODULE

          Padding(
            padding:  EdgeInsets.only(top:10, left:75),
            child: Text("Module",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                fontFamily: "gilory regular",
                color:Color(0XFF444444),

              ),),
          ),


          // Next

          Padding(
            padding:  EdgeInsets.only(left:302, top:20),
            child: SvgPicture.asset("assets/next.svg"),
          ),

        ] ,


      ),);
  }
}




// CUSTOM WIDGET 6 : PROGRESS CONTAINER
class CustomProgressContainer extends StatefulWidget {
  bool isActiveColor ;
  CustomProgressContainer({super.key, this.isActiveColor= false});

  @override
  State<CustomProgressContainer> createState() => _CustomProgressContainerState();
}

class _CustomProgressContainerState extends State<CustomProgressContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color:  widget.isActiveColor ? Color(0XFF6A5AE0) : Color(0XFFF8F8F8),
        borderRadius: BorderRadius.circular(12),
      ),
      width:25,
      height:8,
    );
  }
}



