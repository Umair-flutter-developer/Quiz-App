import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quiz_app/custom.dart';
import 'package:quiz_app/routenames.dart';

class TopicOne extends StatelessWidget {
  const TopicOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:SafeArea(

        //root column
        child: Column(
          children: [

            // I AM SHOWING BACK BUTTON, TOPIC 1 AND TAKE QUIZ :PART 1

            Padding(
              padding:  EdgeInsets.only(top:30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                      onTap:(){
                        Navigator.pop(context, );
                      },
                      child: SvgPicture.asset("assets/back.svg")),
                  Padding(
                    padding:  EdgeInsets.only(left:65, right:30),
                    child: Text(
                      "Topic 1",
                      style: TextStyle(
                        fontFamily: "gilory medium",
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Color(0XFF444444),
                      ),
                    ),
                  ),

                  InkWell(
                    onTap: (){
                      Navigator.pushNamed(context, RouteNames.quizOne);

                    },
                    child: Text(
                      "Take Quiz",
                      style: TextStyle(
                        fontFamily: "gilory medium",
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0XFF6A5AE0),
                      ),
                    ),
                  ),
                ],
              ),
            ),

             // ************************ PART 1 FINISHED ******************


            // HRRE I AM SHOWING TOPIC TITLE

            Padding(
              padding: EdgeInsets.only(top:20, right:190,),
              child: Text("Lorem ipsum",
                style: TextStyle(
                  fontFamily: "montserrat medium",
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0XFF444444),
                ),),
            ),


            //********************** PART 1 FINISHED *********************

            SizedBox(height:10),
            // PARAGRAPH NO 1 : PART 2

            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 10),
              child: Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged. It was popularised in the 1960s with the release of Letraset sheets containing Lorem Ipsum passages, and more recently with desktop publishing software like Aldus PageMaker including versions of Lorem Ipsum.",
                style: TextStyle(
                  fontFamily: "gilory regular",
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0XFF717171),
                ),),
            ),

            //********************** PARAGRAPH 1 FINISHED


            //PARAGRAPH NO 2

            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 10),
              child: Text("It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using 'Content here, content here', making it look like readable English. Many desktop publishing packages and web page editors now use Lorem Ipsum as their default model text, and a search for 'lorem ipsum' will uncover many web sites still in their infancy. ).",
                style: TextStyle(
                  fontFamily: "gilory regular",
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Color(0XFF717171),
                ),),
            ),


            //********************** PARAGRAPH 2 FINISHED

            // HERE IAM SHOWING NEXT CONTAINER


            InkWell(
                onTap:(){
                  Navigator.pushNamed(context, RouteNames.topicTwo);
                },
                child: CustomContainer(title:"Next")),



          ],
        ),
      ),
    );
  }
}
