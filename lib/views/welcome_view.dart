import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:message_me/views/Regester_view.dart';
import 'package:message_me/views/Signin_view.dart';
import 'package:message_me/widgets/custom_button.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Gap(200),
            Center(child: Image.asset('assets/logo/Logo.png', width: 200)),
            Gap(30),
            CustomButton(
              text: 'Sign in',
              color: Color(0xff2FBBA9),
              ontap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) =>  SigninView()),
                );
              },
            ),
            Gap(20),
            CustomButton(
              text: 'register',
              color: Color(0xff1D4587),
               ontap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) =>  RegesterView()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
