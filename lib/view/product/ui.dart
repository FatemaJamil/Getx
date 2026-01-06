import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/ui/product_getx.dart';


class ProductList extends StatelessWidget {
   ProductList({super.key});

 final ProductGetxController pg = Get.put(ProductGetxController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Product List",style: TextStyle(fontSize: 20))),

      body: Obx(()=>ListView.builder(
          itemCount: pg.data.length,
          itemBuilder: (context, index)=> Card(
            child:
            Row(
              spacing: 10,
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 100,
                    width: 150,
                    decoration: BoxDecoration(
                        color: Colors.red
                    ),
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    spacing: 5,
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text("${pg.data[index]['title']}"),
                      Text("${pg.data[index]['category']}"),
                      Row(
                        spacing: 10,

                        children: [
                          Text("${pg.data[index]['price']}"),
                          Text("${pg.data[index]['old_price']}",style: TextStyle(decoration: TextDecoration.lineThrough),),

                        ],
                      ),


                    ],
                  ),
                )
              ],
            ),
          )),),
    );
  }
}
