import 'package:flutter/material.dart';
import 'package:flutter_application_online_groceries/favorurite.dart';
import 'package:flutter_application_online_groceries/widgets/app_button.dart';

class FailedScreen extends StatelessWidget {
  const FailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 300,
      color: Colors.white,
      child: Column(
        children: [
          Row(
            children: [
             Icon(Icons.close ,size: 30,),
            ],
          ),
          Image.asset("assets/failedScreen.png"),
          SizedBox(height: 25,),
          Text("Oops!Order Failed",style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight(600),
            color: Color(0xff181725),
          ),),
         SizedBox(height: 10,),
          Text("Something went tembly wrong.", style: TextStyle(
            fontSize:16,
            fontWeight: FontWeight(400),
            color: Color(0xff7C7C7C),
          ),),

          SizedBox(height: 30,),

          App_Button(text: "Please Try Again", buttoncolor: Color(0xff53B175), textColor: Colors.white),

          App_Button(text: "Back to home", buttoncolor: Colors.white, textColor: Colors.black)
        ],
      ),
    );
  }
}