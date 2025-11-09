import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
    final int currentIndex;
    final ValueChanged<int> ontap;
  const BottomNavBar({super.key,
  required this.currentIndex,
  required this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        currentIndex:  currentIndex,
        onTap: ontap,
        backgroundColor: Colors.grey[500],
          selectedItemColor: Colors.white, 
          unselectedItemColor: Colors.white70, 
          selectedLabelStyle: const TextStyle(color: Colors.white),
          unselectedLabelStyle: const TextStyle(color: Colors.white70),
        items: [
            BottomNavigationBarItem(icon: Icon(Icons.home,color: Colors.white,), label: "Blog"),
            BottomNavigationBarItem(icon: Icon(Icons.bookmark_outline,color: Colors.white,), label: "Bookmarks"),
            BottomNavigationBarItem(icon: Icon(Icons.person,color: Colors.white,), label: "Profile"),
        ]
      );
    }
}
