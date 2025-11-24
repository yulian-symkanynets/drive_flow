import 'package:drive_trace_app/screens/home_screen.dart';
import 'package:drive_trace_app/screens/rides_screen.dart';
import 'package:drive_trace_app/widgets/bottom_menu.dart';
import 'package:flutter/material.dart';

class MainScreenNavigation extends StatefulWidget {
  const MainScreenNavigation({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MainScreenNavigationState();
  }
}

class _MainScreenNavigationState extends State<MainScreenNavigation> {
  final PageController _pageController = PageController();
  int currentIndex = 1;

  void onTabTap(int index) {
    setState(() => currentIndex = index);
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1e1e1e),
      body: PageView(
        controller: _pageController,
        physics: BouncingScrollPhysics(),
        onPageChanged: (index) {
          setState(() => currentIndex = index);
        },
        children: const [RidesScreen(), HomeScreen()],
      ),
      bottomNavigationBar: BottomMenu(onTap: onTabTap, currentIndex: currentIndex,),
    );
  }
}
