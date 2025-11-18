import 'package:example/controller/bottomNavigationController/bottomNavigationController.dart';
import 'package:example/screen/home_screen/home_screen.dart';
import 'package:example/screen/settingScreen/settingScreen.dart';
import 'package:example/screen/studentScreen/studentScreen.dart';
import 'package:example/screen/teacherScreen/teacherScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  List<Widget> screen = [
    HomeScreen(),
    Studentscreen(),
    Settingscreen(),

    Teacherscreen(),
  ];

  BottomNavigationController _navigationController = Get.put(
    BottomNavigationController(),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<BottomNavigationController>(
        builder: (controller) {
          return screen[controller.SelectedIndex];
        },
      ),
      bottomNavigationBar: GetBuilder<BottomNavigationController>(
        builder: (controller) {
          return BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            elevation: 5,
            currentIndex: controller.SelectedIndex,
            showUnselectedLabels: true,
            selectedItemColor: Colors.green,
            unselectedItemColor: Colors.red,
            showSelectedLabels: true,
            onTap: (value) {
              controller.changeIndex(value);
            },
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view),
                label: 'student',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.settings),
                label: 'setting',
              ),
              BottomNavigationBarItem(icon: Icon(Icons.man), label: 'Teacher'),
            ],
          );
        },
      ),
    );
  }
}
