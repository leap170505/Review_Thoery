
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Review',
      home: Scaffold(
        body: Container(
          padding: const EdgeInsets.all(40),
          child: Column(            
            children:[
              GradientButton(text: 'Hello 1', start:Colors.blue[300]!, end: Colors.blue[100]!),
              GradientButton(text: 'Hello 2', start:Colors.blue[300]!, end: Colors.blue[500]!),
              GradientButton(text: 'Hello 3', start:Colors.blue[500]!, end: Colors.blue[700]!),
            ],            
          ),
        ),
      ),
    ),
  );
}

class GradientButton extends StatelessWidget {
  final String text;
  final Color start;
  final Color end;
  const GradientButton({
    super.key,
    required this.text,
    this.start = Colors.blue,
    this.end = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.fromLTRB(0, 20, 0, 0),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            start,
            end,
          ]
        ),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      child: Center(
        child: Text(
        text,
        style: TextStyle(
          fontSize: 50,
          color: Colors.white,
          ),
        ),
      ) 
    );
  }
}