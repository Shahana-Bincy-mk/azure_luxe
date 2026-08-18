import 'package:azure_luxe/apage.dart';
import 'package:azure_luxe/bn.dart';
import 'package:flutter/material.dart';

class AzureSplash extends StatefulWidget {
  @override
  _AzureSplashState createState() => _AzureSplashState();
}

class _AzureSplashState extends State<AzureSplash> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacityAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    
    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    
    _slideAnimation = Tween<Offset>(begin: Offset(0, 0.3), end: Offset(0, 0)).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    
    _controller.forward();
    
    
    _controller.forward().then((value) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Apage()));
    });
    
  }

  @override
  void dispose() {
   
    _controller.dispose(); 
    super.dispose();
    
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor:Color(0xFFF0F8FF), 
      body: Center(
        child: FadeTransition(
          opacity: _opacityAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Image.asset(
              'assets/ggo.png', 
              width: 250,
              height: 250,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}