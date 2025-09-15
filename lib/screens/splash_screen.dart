import 'package:flutter/material.dart';
import 'package:food/widgets/custom_text.dart';

import '../widgets/bottom_nav_bar.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    splashScreen();
  }
  Future splashScreen() async{
    await Future.delayed(const Duration(seconds: 3));
    if(mounted){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>BottomNavBar()));
    }
  }
  @override
  Widget build(BuildContext context) {
    final width=MediaQuery.of(context).size.width;
    final height=MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: CustomText(text: "Splash Screen",fontWeight: FontWeight.bold,fontSize: 40,))
        ],
      )),
    );
  }
}
