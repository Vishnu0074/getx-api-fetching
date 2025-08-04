import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:progetx/productcontroller.dart';

class Prolist extends StatelessWidget {
  const Prolist({super.key});

  @override
  Widget build(BuildContext context) {
    Productcontroller productcontroller = Get.find();
    productcontroller.fetch();
    return Scaffold(
      body: GetBuilder(
        builder: (Productcontroller controller) {
          return ListView.builder(
            itemCount: controller.plist.length,
            itemBuilder: (BuildContext context, int index) {
              return ListTile(
                title:Text("${controller.plist[index].title}"),
                subtitle: Text("${controller.plist[index].description}"),
              );
            },
          );
        },
      ),
    );
  }
}
