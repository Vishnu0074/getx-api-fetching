import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:progetx/countctrlr.dart';
import 'package:progetx/listpro.dart';
import 'package:progetx/productcontroller.dart';

void main() {
  Get.put(Countcontroller());
  Get.put(Productcontroller());
  //Get.lazyPut(()=>Countcontroller());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
      initialRoute: '/',
      getPages: [
        GetPage(name: "/", page: () => Home()),
        GetPage(name: "/about", page: () => About()),
        GetPage(name: "/list", page: () => Prolist()),

      ],
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final Countcontroller c=Get.put(Countcontroller());
    return Scaffold(
      backgroundColor: Colors.indigoAccent,
//      floatingActionButton: FloatingActionButton(),
      body:

      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(()=>Text("${c.count}")),
            ElevatedButton(
              onPressed: () {
                Get.toNamed("/about", arguments: {"name": "MyName"});

                //Get.off(About()); Navigate to, and remove current page.
                //Get.off(About()); Navigate to, and remove routes untill.
                //Get.back(); Navigate to previous page;
              },
              child: Text("About"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Get.snackbar(
                  "Hi",
                  "Chellom",
                  mainButton: TextButton(
                    onPressed: () {},
                    child: Text("Delete"),
                  ),
                  snackPosition: SnackPosition.BOTTOM,
                  duration: Duration(seconds: 3),
                );
              },
              child: Text("Snack"),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Get.defaultDialog(
                  title: "Exit?",
                  content: Text("Are you sure want to exit"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.toNamed("/about", arguments: {"name": "MyName"});
                      },
                      child: Text("Yes"),
                    ),
                  ],
                );
              },
              child: Text("Default"),
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: (){
              c.increment();
            }, child: Icon(Icons.add)),
            ElevatedButton(onPressed: (){
              Get.toNamed("/list");
            }, child: Icon(Icons.label_important_outline)),
          ],
        ),

      ),

    );
  }
}

class About extends StatelessWidget {
  String? name;
  About({super.key, this.name});

  @override
  Widget build(BuildContext context) {
    final data = Get.arguments as Map;
    name = data['name'];
    return Scaffold(
      backgroundColor: Colors.teal,
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        title: Text("${name}"),
      ),
    );
  }
}
