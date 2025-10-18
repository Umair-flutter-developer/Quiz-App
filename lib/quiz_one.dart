import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/routenames.dart';

import 'custom.dart';

// HERE I AM MAKING A CLASS TO ASSIST THE FORMATION OF LIST

class QuizOne extends StatefulWidget {
  bool changeIcon1 ;
  bool changeIcon2 ;
  bool changeIcon3 ;
  bool changeIcon4 ;
   QuizOne({super.key, this.changeIcon1= true,
     this.changeIcon2= true,
     this.changeIcon3= true,
     this.changeIcon4= true});

  @override
  State<QuizOne> createState() => _QuizOneState();
}

class _QuizOneState extends State<QuizOne> {

   int currentQuestionIndex = 0;
    String beforeCheck1 = "assets/after tick.svg" ;
    String beforeCheck2 = "assets/after tick.svg" ;
    String beforeCheck3 = "assets/after tick.svg" ;
    String beforeCheck4 = "assets/after tick.svg" ;


   List<Map<String, dynamic>> QO = [
     // MAP 1
     {
       "question": "Tree leaves are.?",
       "option1": "Red",
       "option2": "Green",
       "option3": "Black",
       "option4": "White",
     },

     // MAP 2
     {
       "question": "Color of sky is.?",
       "option1": "Yellow",
       "option2": "Purple",
       "option3": "White",
       "option4": "Blue",
     },

     // MAP 3
     {
       "question": "Car has number of tyres.?",
       "option1": "1",
       "option2": "2",
       "option3": "4",
       "option4": "8",
     },

     // MAP 4
     {
       "question": "Sun rises from the.?",
       "option1": "North",
       "option2": "East",
       "option3": "West",
       "option4": "South",
     },

     // MAP 5
     {
       "question": "Water is.?",
       "option1": "Solid",
       "option2": "Liquid",
       "option3": "Gas",
       "option4": "None",
     },

     // MAP 6
     {
       "question": "Grass color is.?",
       "option1": "Red",
       "option2": "Blue",
       "option3": "Green",
       "option4": "Yellow",
     },

     // MAP 7
     {
       "question": "Stars are visible at.?",
       "option1": "Morning",
       "option2": "Night",
       "option3": "Afternoon",
       "option4": "Evening",
     },

     // MAP 8
     {
       "question": "Apples are usually.?",
       "option1": "Blue",
       "option2": "Red",
       "option3": "Black",
       "option4": "White",
     },

     // MAP 9
     {
       "question": "Human body has how many legs?",
       "option1": "1",
       "option2": "2",
       "option3": "3",
       "option4": "4",
     },

     // MAP 10
     {
       "question": "Fish lives in.?",
       "option1": "Air",
       "option2": "Land",
       "option3": "Water",
       "option4": "Desert",
     },
   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        //ROOT COLUMN

        body: SafeArea(
            child: Column(
                children: [

                  //HERE I AM SHOWING BACK BUTTON AND QUIZ  : PART 1

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 30, top: 30),
                        child: InkWell(
                            onTap: () {
                              setState(() {
                                if(currentQuestionIndex>0) {
                                  currentQuestionIndex--;
                                }}
                                );
                            },
                            child: SvgPicture.asset("assets/back.svg")),
                      ),
                      Padding(
                        padding: EdgeInsets.only(right: 160, top: 33),
                        child: Text("Quiz",
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: "gilory medium",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFF444444),
                          ),),
                      ),
                    ],
                  ),


                  //****************************  PART 1 FINISHED  *****************

                  Padding(
                    padding: EdgeInsets.only(top: 15, right: 190),
                    child: Text("Select Options",
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: "gilory medium",
                        fontWeight: FontWeight.w400,
                        color: Color(0XFF444444),
                      ),
                    ),
                  ),


                  //************************ PART 2 FINISHED ******************
                  Padding(
                    padding: EdgeInsets.only(right: 30, top: 2),
                    child: Text("Select right answer from given options",
                      style: TextStyle(
                        fontSize: 13,
                        fontFamily: "gilory regular",
                        fontWeight: FontWeight.w400,
                        color: Color(0XFF717171),
                      ),
                    ),
                  ),

                  // HERE I AM SHOWING PROGRESS CONTAINER : PART 3

                  SizedBox(
                    height: 10,
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(

                        children: [

                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 0,
                          ),
                          SizedBox(
                              width: 10
                          ),

                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 1,

                          ),
                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 2,
                          ),
                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 3,
                          ),
                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 4,
                          ),

                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 5,
                          ),
                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 6,
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 7,
                          ),
                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 8,
                          ),
                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 9,
                          ),
                          SizedBox(
                              width: 10
                          ),
                          CustomProgressContainer(
                            isActiveColor: currentQuestionIndex == 10,
                          ),
                          SizedBox(
                              width: 10
                          ),



                        ],
                      ),
                    ),
                  ),


                  //*********************** PART 3 FINISHED *****************

                  SizedBox(height: 40),

                  // ********************* PART 3 FINISHED *****************


                  // HERE I AM SHOWING QUESTION OF EVERY QUIZ : PART 4

                  Padding(
                    padding:  EdgeInsets.only(left:17),
                    child: Align(
                        alignment:Alignment.centerLeft,
                        child: Text(QO[currentQuestionIndex]["question"])),
                  ),

                  // ********************* PART 4 FINISHED *****************


                  SizedBox(
                    height:20 ,
                  ),

                  //HERE I AM SHOWING OPTIONS OF QUIZ : PART 5


                  //OPTION 1

                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color:Colors.grey[200],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        width:334,
                        height:58,
                      ),



                      Padding(padding: EdgeInsets.only(right: 130, left:10, top:16),
                        child: Text(QO[currentQuestionIndex]["option1"],
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "gilory medium",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFF444444),
                          ),
                        ),
                      ),
                      
                      
                      Padding(
                        padding: EdgeInsets.only(top:16, left:300),
                        child: InkWell(
                          onTap: (){
                            setState(() {
                              print("Hello");
                              widget.changeIcon2 = false;
                              widget.changeIcon3 = false;
                              widget.changeIcon4 = false;
                              widget.changeIcon1 ?
                              beforeCheck1 ="assets/Check.svg" :
                                  beforeCheck1= "assets/after tick.svg";
                            });

                          },
                            child: SvgPicture.asset(beforeCheck1)),
                      )

                    ],
                  ),


                  SizedBox(
                    height:20,
                  ),

                  // OPTION 2


                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color:Colors.grey[200],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        width:334,
                        height:58,
                      ),



                      Padding(padding: EdgeInsets.only(right: 130, left:10, top:16),
                        child: Text(QO[currentQuestionIndex]["option2"],
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "gilory medium",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFF444444),
                          ),
                        ),
                      ),


                      Padding(
                        padding: EdgeInsets.only(top:16, left:300),
                        child: InkWell(
                            onTap: (){
                              setState(() {
                                widget.changeIcon1 = false;
                                widget.changeIcon3 = false;
                                widget.changeIcon4 = false;
                                widget.changeIcon2 ?
                                beforeCheck2 ="assets/Check.svg" :
                                    beforeCheck2="assets/after tick.svg";
                              });

                            },
                            child: SvgPicture.asset(beforeCheck2)),
                      )

                    ],
                  ),

                  SizedBox(
                    height:20,
                  ),


                  // OPTION 3
                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color:Colors.grey[200],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        width:334,
                        height:58,
                      ),



                      Padding(padding: EdgeInsets.only(right: 130, left:10, top:16),
                        child: Text(QO[currentQuestionIndex]["option3"],
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "gilory medium",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFF444444),
                          ),
                        ),
                      ),


                      Padding(
                        padding: EdgeInsets.only(top:16, left:300),
                        child: InkWell(
                            onTap: (){
                              setState(() {
                                widget.changeIcon1= false;
                                widget.changeIcon2= false;
                                widget.changeIcon4= false;

                                 widget.changeIcon3 ?
                                beforeCheck3 ="assets/Check.svg" :
                                     beforeCheck3 = "assets/after tick.svg";
                              });

                            },
                            child: SvgPicture.asset(beforeCheck3)),
                      )

                    ],
                  ),

                  SizedBox(
                    height:20,
                  ),


                  // OPTION4

                  Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color:Colors.grey[200],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        width:334,
                        height:58,
                      ),



                      Padding(padding: EdgeInsets.only(right: 130, left:10, top:16),
                        child: Text(QO[currentQuestionIndex]["option4"],
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: "gilory medium",
                            fontWeight: FontWeight.w400,
                            color: Color(0XFF444444),
                          ),
                        ),
                      ),


                      Padding(
                        padding: EdgeInsets.only(top:16, left:300),
                        child: InkWell(
                            onTap: (){
                              setState(() {
                                widget.changeIcon1= false;
                                widget.changeIcon2= false;
                                widget.changeIcon3= false;


                                widget.changeIcon4 ?
                                beforeCheck4 ="assets/Check.svg" :
                                    beforeCheck4 = "assets/after tick.svg";
                              });

                            },
                            child: SvgPicture.asset(beforeCheck4)),
                      )

                    ],
                  ),




                  // ***************************  PART 5 FINISHED ****************
                  
                  
                  //HERE I AM SHOWING NEXT CONTAINER : PART 6
                  
                  Padding(
                    padding:  EdgeInsets.only(top:70),
                    child: InkWell(
                        onTap:(){
                        setState(() {
                          if(currentQuestionIndex < QO.length-1){
                            currentQuestionIndex++;
                            beforeCheck1 = 'assets/after tick.svg';
                            beforeCheck2 = 'assets/after tick.svg';
                            beforeCheck3 = 'assets/after tick.svg';
                            beforeCheck4 = 'assets/after tick.svg';
                            widget.changeIcon1 = true;
                            widget.changeIcon2 = true;
                            widget.changeIcon3 = true;
                            widget.changeIcon4 = true;

                          }else{
                            Navigator.pushNamed(context, RouteNames.taskCompleted);
                          }
                        });

                        },child: Padding(
                          padding:  EdgeInsets.only(bottom:30),
                          child: CustomContainer(title: "Next"),
                        )),
                  ),




                  
                  
                ])
        )
    );
  }}