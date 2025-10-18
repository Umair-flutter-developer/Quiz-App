
import'package:flutter/material.dart';
import 'package:quiz_app/change_password_two.dart';
import 'package:quiz_app/email_confirmation.dart';
import 'package:quiz_app/forgot_password_three.dart';
import 'package:quiz_app/forgot_password_two.dart';
import 'package:quiz_app/module_one.dart';
import 'package:quiz_app/password_change_one.dart';
import 'package:quiz_app/password_reset.dart';
import 'package:quiz_app/profile.dart';
import 'package:quiz_app/quiz_one.dart';
import 'package:quiz_app/routenames.dart';
import 'package:quiz_app/signup_screen.dart';
import 'package:quiz_app/task_completed.dart';
import 'package:quiz_app/topic_four.dart';
import 'package:quiz_app/topic_one.dart';
import 'package:quiz_app/topic_three.dart';
import 'package:quiz_app/topic_two.dart';
import 'exam_simulation_one.dart';
import 'exam_simulation_two.dart';
import 'forgot_password.dart';
import 'module_one.dart';
import 'home_screen.dart';
import 'login_screen.dart';
import 'module_three.dart';
import 'module_two.dart';

void main(){
 runApp(MyApp());


}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateRoute: (settings){
        switch(settings.name){
          case RouteNames.emailConfirmation:
            return MaterialPageRoute(builder: (context) => EmailConfirmation());
          case RouteNames.logIn :
            return MaterialPageRoute(builder: (context) => LogInScreen());
          case RouteNames.passwordReset :
            return MaterialPageRoute(builder: (context) => PasswordReset());
          case RouteNames.homeScreen :
            return MaterialPageRoute(builder: (context) => HomeScreen());
          case RouteNames.moduleOne :
            return MaterialPageRoute(builder: (context) => ModuleOne());
          case RouteNames.topicOne:
            return MaterialPageRoute(builder: (context) => TopicOne());
          case RouteNames.topicTwo :
            return MaterialPageRoute(builder :(context) => TopicTwo());
          case RouteNames.topicThree :
            return MaterialPageRoute(builder : (context) => TopicThree());
          case RouteNames.topicFour :
            return MaterialPageRoute(builder: (context) => TopicFour());
          case RouteNames.moduleTwo :
            return MaterialPageRoute(builder :(context) => ModuleTwo());
          case RouteNames.moduleThree :
            return MaterialPageRoute(builder: (context) => ModuleThree());
          case RouteNames.passwordChangeOne :
            return MaterialPageRoute(builder: (context) => PasswordChangeOne());
          case RouteNames.changePasswordTwo :
            return MaterialPageRoute(builder: (context) => ChangePasswordTwo());
          case RouteNames.Profile:
            return MaterialPageRoute(builder: (context) => Profile());
          case RouteNames.quizOne :
            return MaterialPageRoute(builder: (context) => QuizOne());
          case RouteNames.examSimulationOne :
            return MaterialPageRoute(builder: (context) => ExamSimulationOne());
          case RouteNames.examSimulationTwo :
            return MaterialPageRoute(builder: (context) => ExamSimulationTwo());
          case RouteNames.signUpScreen :
            return MaterialPageRoute(builder: (context) => SignUpScreen());
          case RouteNames.taskCompleted :
            return MaterialPageRoute(builder: (context) => TaskCompleted());
          case RouteNames.forgotPasswordOne :
            return MaterialPageRoute(builder: (context) => ForgotPasswordScreenOne());
          case RouteNames.forgotPasswordTwo :
            return MaterialPageRoute(builder: (context) => ForgotPasswordTwo());
          case RouteNames.forgotPasswordThree :
            return MaterialPageRoute(builder : (context) => ForgotPasswordThree());


        }
      },
      debugShowCheckedModeBanner: false,
      home: LogInScreen(),
    );
  }
}
