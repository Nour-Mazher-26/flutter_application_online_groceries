import 'package:flutter/material.dart';

class App_Button extends StatelessWidget {
  const App_Button({super.key, required this.text, required this.buttoncolor});
  final String text;
  final Color buttoncolor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 24.5),
      width: double.infinity,
      decoration: BoxDecoration(
        color: buttoncolor,
        borderRadius: BorderRadius.circular(19),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight(600),
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
