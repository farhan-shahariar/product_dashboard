import 'package:get/get.dart';
import 'package:product_dashboard/presentation/state_holders/product_controller.dart';

class ControllerBinder extends Bindings{
  @override
  void dependencies() {
   Get.put(ProductController());
  }

}