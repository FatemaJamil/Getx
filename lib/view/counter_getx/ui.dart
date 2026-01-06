import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:project_getx/view/counter_getx/controller_getx.dart';

class CounterWithGetx extends StatelessWidget {
   CounterWithGetx({super.key});

  final CounterController cc =Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Counter Screen With Getx",style: TextStyle(color: Colors.white),),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text("tap this",style: TextStyle(fontSize: 30),),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Obx(()=>  Text("${cc.counter}",style: TextStyle(fontSize: 30),),),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(onPressed: (){

                cc.increment();
              }, child: Text("INC")),
              ElevatedButton(onPressed: (){
                cc.decrement();
              }, child: Text("DEC"))
            ],
          ),


        ],
      ),
    );
  }
}
