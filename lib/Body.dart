import 'package:flutter/material.dart';
import 'package:passagem_do_dia/constants.dart';
import 'dart:math';

class Body extends StatefulWidget {
  const Body({super.key});

  @override
  State<Body> createState() => _BodyState();
}

class _BodyState extends State<Body> {
  String _text = "Passagem do dia";
  int _randomNumber = 0;

  void randomizeText(){
    _randomNumber = Random().nextInt(bibleList.length);

    setState(() {
    this._text = bibleList[this._randomNumber];
    });
  }

  @override
  Widget build(BuildContext context) {
    return 
    Container(
      padding: EdgeInsets.all(defaultPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(
            "Images/Oratório.png"
          ),

          Text(
            mainAppText,
            style: TextStyle(
              fontSize: bodyFontSize
            ),
          ),
          
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: mainColor
            ),
            onPressed: (){
              randomizeText();
            },
            child: Text(
              buttonText,
              style: TextStyle(
                fontSize: buttonFontSize,
                color: Colors.white
              ),
            )
          ),

          Text(
            this._text,
            style: TextStyle(
              fontSize: bibleFontSize,
              fontStyle: FontStyle.italic
            ),
          )
        ],
      )
    );
  }
}
