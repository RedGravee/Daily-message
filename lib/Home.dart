import 'package:flutter/material.dart';
import 'package:passagem_do_dia/constants.dart';
import 'package:passagem_do_dia/Body.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(
          title: Text(
            appBarText,
            style: TextStyle(
              fontSize: appBarFontSize,
              color: Colors.black,
            ),
          ),
          backgroundColor: mainColor,
        ),
        body: Body(),
      );
  }
}
