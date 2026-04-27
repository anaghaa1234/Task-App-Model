import 'package:flutter/material.dart';
import 'package:task/view/active_task_screen.dart';
import 'package:task/view/completed_tasks_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    ActiveTaskScreen(),
    CompletedTasksScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() => currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "Active",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.check),
            label: "Completed",
          ),
        ],
      ),
    );
  }
}