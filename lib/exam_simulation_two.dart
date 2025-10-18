import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';

class ExamSimulationTwo extends StatefulWidget {
  const ExamSimulationTwo({super.key});

  @override
  State<ExamSimulationTwo> createState() => _ExamSimulationTwoState();
}

class _ExamSimulationTwoState extends State<ExamSimulationTwo> {
  bool changeIcon1 = true;
  bool changeIcon2 = true;
  bool changeIcon3 = true;
  bool changeIcon4 = true;

  int currentQuestionIndex = 0;

  String beforeCheck1 = "assets/after tick.svg";
  String beforeCheck2 = "assets/after tick.svg";
  String beforeCheck3 = "assets/after tick.svg";
  String beforeCheck4 = "assets/after tick.svg";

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

  void decider() {
    currentQuestionIndex++;
    if (currentQuestionIndex < QO.length - 1) {
      currentQuestionIndex++;
    } else {
      Navigator.pushNamed(context, RouteNames.taskCompleted);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,

      // ROOT COLUMN
      body: SafeArea(
        child: Column(
          children: [
            // HERE I AM SHOWING BACK BUTTON AND EXAM SIMULATION : PART 1
            Row(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 26, left: 20),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        currentQuestionIndex--;
                      });
                    },
                    child: SvgPicture.asset("assets/back.svg"),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 29, left: 65),
                  child: Text(
                    "Exam Simulation",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 17,
                      fontFamily: "gilory medium",
                      color: Color(0XFF444444),
                    ),
                  ),
                ),
              ],
            ),

            // **************** PART 1 FINISHED ********************

            // HERE I AM SHOWING SELECTION OPTION : PART 2
            Padding(
              padding: EdgeInsets.only(top: 25, right: 210),
              child: Text(
                "Select Option",
                style: TextStyle(
                  fontFamily: "gilory medium",
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Color(0XFF444444),
                ),
              ),
            ),

            // **************** PART 2 FINISHED ********************

            // HERE I AM SHOWING SELECT RIGHT ANSWER FROM GIVEN OPTIONS
            Padding(
              padding: EdgeInsets.only(right: 45),
              child: Text(
                "Select right answer from given options",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 13,
                  fontFamily: "gilory regular",
                  color: Color(0XFF717171),
                ),
              ),
            ),

            // **************** PART 3 FINISHED ********************
            SizedBox(height: 10),

            // HERE I AM SHOWING PROGRESS CONTAINER : PART 4


              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex == 0,
                      ),
                      SizedBox(
                        width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor:  currentQuestionIndex == 1,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex == 2,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex == 3,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex == 4,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex == 5,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex ==6,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex ==7,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex ==8,
                      ),
                      SizedBox(
                          width:10
                      ),
                      CustomProgressContainer(
                        isActiveColor: currentQuestionIndex ==9,
                      ),



                    ],
                  ),
                ),
              ),


            // **************** PART 4 FINISHED ********************

            // HERE I AM SHOWING QUESTION OF EVERY QUIZ  : PART 5
            Padding(
              padding: EdgeInsets.only(top: 40, right: 190, left: 17),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  QO[currentQuestionIndex]["question"],
                  style: TextStyle(
                    fontSize: 13,
                    fontFamily: "gilory medium",
                    fontWeight: FontWeight.w400,
                    color: Color(0XFF444444),
                  ),
                ),
              ),
            ),

            // **************** PART 5 FINISHED ********************
            SizedBox(height: 15),

            // **************** PART 6 FINISHED ********************

            //HERE I AM SHOWING OPTIONS OF EVERY QUIZ : PART 5

            //OPTION 1
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  width: 334,
                  height: 58,
                ),

                Padding(
                  padding: EdgeInsets.only(right: 130, left: 10, top: 16),
                  child: Text(
                    QO[currentQuestionIndex]["option1"],
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "gilory medium",
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF444444),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 16, left: 300),
                  child: InkWell(
                    onTap: () {
                      setState(() {


                        changeIcon1
                            ? beforeCheck1 = "assets/Check.svg"
                            : beforeCheck1 = "assets/after tick.svg";


                        changeIcon2 = false;
                        changeIcon3 = false;
                        changeIcon4 = false;
                      });
                    },
                    child: SvgPicture.asset(beforeCheck1),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // OPTION 2
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  width: 334,
                  height: 58,
                ),

                Padding(
                  padding: EdgeInsets.only(right: 130, left: 10, top: 16),
                  child: Text(
                    QO[currentQuestionIndex]["option2"],
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "gilory medium",
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF444444),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 16, left: 300),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        changeIcon1 = false;
                        changeIcon3 = false;
                        changeIcon4 = false;

                        changeIcon2
                            ? beforeCheck2 = "assets/Check.svg"
                            : beforeCheck2 = "assets/after tick.svg";
                      });
                    },
                    child: SvgPicture.asset(beforeCheck2),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // OPTION 3
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  width: 334,
                  height: 58,
                ),

                Padding(
                  padding: EdgeInsets.only(right: 130, left: 10, top: 16),
                  child: Text(
                    QO[currentQuestionIndex]["option3"],
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "gilory medium",
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF444444),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 16, left: 300),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        changeIcon1 = false;
                        changeIcon2 = false;
                        changeIcon4 = false;

                        changeIcon3
                            ? beforeCheck3 = "assets/Check.svg"
                            : beforeCheck3 = "assets/after tick.svg";
                      });
                    },
                    child: SvgPicture.asset(beforeCheck3),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // OPTION4
            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(16),
                  ),
                  width: 334,
                  height: 58,
                ),

                Padding(
                  padding: EdgeInsets.only(right: 130, left: 10, top: 16),
                  child: Text(
                    QO[currentQuestionIndex]["option4"],
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: "gilory medium",
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF444444),
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(top: 16, left: 300),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        changeIcon1 = false;
                        changeIcon2 = false;
                        changeIcon3 = false;

                        changeIcon4
                            ? beforeCheck4 = "assets/Check.svg"
                            : beforeCheck4 = "assets/after tick.svg";
                      });
                    },
                    child: SvgPicture.asset(beforeCheck4),
                  ),
                ),
              ],
            ),

            //HERE I AM SHOWING NEXT CONTAINER : PART 7
            Padding(
              padding: EdgeInsets.only(top: 60),
              child: InkWell(
                onTap: () {
                  setState(() {
                    if (currentQuestionIndex < QO.length - 1) {
                      currentQuestionIndex++;
                      beforeCheck1 = 'assets/after tick.svg';
                      beforeCheck2 = 'assets/after tick.svg';
                      beforeCheck3 = 'assets/after tick.svg';
                      beforeCheck4 = 'assets/after tick.svg';

                      changeIcon1 = true;
                      changeIcon2 = true;
                      changeIcon3 = true;
                      changeIcon4 = true;


                    } else {
                      Navigator.pushNamed(context, RouteNames.taskCompleted);
                    }
                  });
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: 30),
                  child: CustomContainer(title: "Next"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
