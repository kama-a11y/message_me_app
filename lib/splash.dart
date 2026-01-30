import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:message_me/views/chat_view.dart';
import 'package:message_me/views/welcome_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash>
    with SingleTickerProviderStateMixin {
    final _auth = FirebaseAuth.instance;
    
  @override
  void initState() {
    super.initState();
    Future.delayed(
      const Duration(seconds: 2),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => 
          _auth.currentUser != null ?const ChatView(): 
          const WelcomeView()),
        );
      },
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      body: Center(
        child: Column(
          children: [
                  Gap(300),
                 Center(child: Image.asset('assets/logo/Logo.png',width: 200,))    
          
          ],
        ),
      ),
    );
  }
}
