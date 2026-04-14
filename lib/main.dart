import 'package:flutter/material.dart';
import 'package:passagem_do_dia/Home.dart';
import 'package:passagem_do_dia/constants.dart';

void main(){
  runApp(
    MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      home: Home(),
    )
  );
}
