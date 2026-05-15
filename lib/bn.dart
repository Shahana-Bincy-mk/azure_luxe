import 'package:azure_luxe/home.dart';
import 'package:azure_luxe/offers.dart';
import 'package:azure_luxe/profile.dart';
import 'package:azure_luxe/saved.dart';
import 'package:flutter/material.dart';

class Bn extends StatefulWidget {
  const Bn({super.key});

  @override
  State<Bn> createState() => _BnState();
}

class _BnState extends State<Bn> {
  int currentIndex = 0;
  List screens =[ const Home(),const Offers(),const Saved() ,const Profile(),];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() => currentIndex =value);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Color.fromARGB(255, 6, 78, 172),
        unselectedItemColor:Colors.black54,
        items: const [BottomNavigationBarItem(icon:
        Icon(Icons.home_outlined,),label:'Home'),
        
        BottomNavigationBarItem(icon: Icon(Icons.local_offer,),label: 'Offers',),
        
        BottomNavigationBarItem(icon: Icon(Icons.favorite,),label: 'Saved'),
        BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined,),label: 'Profile'),
        ],
        ),
    );
  }
}