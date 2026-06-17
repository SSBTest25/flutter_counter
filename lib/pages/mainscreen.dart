import 'package:counter_app/pages/about.dart';
import 'package:counter_app/pages/home.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
 {
  
  // Bottom Nav
  int selectedIndex = 0;
  List<Widget> screens = [Home(), About()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(171, 50, 0, 59),
    
      body: screens[selectedIndex],
     

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (int index) {
          selectedIndex = index;
          setState(() {});
        },
        
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(color: Colors.white),
        ),

        indicatorColor: const Color.fromARGB(171, 50, 0, 59),
        backgroundColor: const Color.fromARGB(171, 50, 0, 59),
        destinations: [
          NavigationDestination(icon: Icon(Icons.home, color:Colors.white), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.info, color:Colors.white), label: 'About'),
        ],
      ),
    );
  }
}
