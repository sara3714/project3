import 'package:flutter/material.dart';
import 'package:project3/pages/screen1.dart';
import 'package:project3/pages/screen2.dart';
import 'package:project3/pages/screen3.dart';
import 'package:project3/pages/screen4.dart';
void main(){
  runApp(Myapp());
}
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute:"/" ,
      routes:{
        "/":(context)=>  Screen1(),
        "/scr2":(context)=>  Screen2(),
        "/scr3":(context)=>  Screen3(),
        "/scr4":(context)=>  Screen4(),
      } ,
    );
  }
}
