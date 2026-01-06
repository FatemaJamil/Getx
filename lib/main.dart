
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_getx/view/counter/ui.dart';
import 'package:project_getx/view/counter_getx/ui.dart';
import 'package:project_getx/view/product/ui.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home:ProductList() ,
    );
  }
}

