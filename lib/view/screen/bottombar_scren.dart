import 'package:chatifys/controller/controller.dart';
import 'package:chatifys/view/screen/call_screen.dart';
import 'package:chatifys/view/screen/home_screen.dart';
import 'package:chatifys/view/screen/upadate_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BottombarScreen extends StatefulWidget {
  const BottombarScreen({super.key});

  @override
  State<BottombarScreen> createState() => _BottombarScreenState();
}

class _BottombarScreenState extends State<BottombarScreen> {
  final List<Widget> pages = const [
    HomeScreen(),
    UpdateScreen(),
    CallsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select<Controller, int>(
      (controller) => controller.selectedindex,
    );

    final controller = context.read<Controller>();

    const green = Color.fromARGB(255, 46, 20, 151);

    Widget navIcon(IconData filledIcon, IconData outlinedIcon, int index) {
      final isSelected = selectedIndex == index;
      return Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? green.withOpacity(0.18) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          isSelected ? filledIcon : outlinedIcon,
          color: isSelected ? green : Colors.grey.shade500,
          size: 24,
        ),
      );
    }

    return Scaffold(
      body: IndexedStack(index: selectedIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        onTap: controller.changeData,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: [
          BottomNavigationBarItem(
            icon: navIcon(Icons.chat_outlined, Icons.chat, 0),
            label: 'Chats',
          ),
          BottomNavigationBarItem(
            icon: navIcon(Icons.update_outlined, Icons.update, 1),
            label: 'Updates',
          ),
          BottomNavigationBarItem(
            icon: navIcon(Icons.phone_outlined, Icons.phone, 2),
            label: 'Calls',
          ),
        ],
      ),
    );
  }
}
