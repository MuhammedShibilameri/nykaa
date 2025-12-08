import 'package:flutter/material.dart';
import 'package:nyka/Accont.dart';
import 'package:nyka/Categories.dart';
import 'package:nyka/OfferPage.dart';
import 'package:nyka/nyka_home.dart';

class BottomNavScreen extends StatefulWidget {
  BottomNavScreen({super.key});

  final List screens = [NykaHomeScreen(), OfferPage(), Categories(), Account()];

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int CurrentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.screens[CurrentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: CurrentIndex,
        backgroundColor: Colors.black,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_offer_outlined),
            label: "Offers ",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.apps), label: "Categories"),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: "Account",
          ),
        ],

        onTap: (value) {
          setState(() {
            CurrentIndex = value;
          });
        },
      ),
    );
  }
}
