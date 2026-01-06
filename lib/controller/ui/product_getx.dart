
import 'package:get/get.dart';

import '../api/product.dart';

class ProductGetxController extends GetxController{

RxList data= [].obs;


getProduct()async{
  data.value= await ProductApi().getProduct();


}
 @override
  void onInit() {
   getProduct();
    super.onInit();
  }
}