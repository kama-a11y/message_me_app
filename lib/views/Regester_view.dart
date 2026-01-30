import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:message_me/views/Signin_view.dart';
import 'package:message_me/views/chat_view.dart';
import 'package:message_me/widgets/custom_button.dart';
import 'package:message_me/widgets/custom_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:message_me/widgets/custom_text.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
class RegesterView extends StatefulWidget {
   RegesterView({super.key});

  @override
  State<RegesterView> createState() => _RegesterViewState();
}

class _RegesterViewState extends State<RegesterView> {
final TextEditingController _Email =TextEditingController();

final TextEditingController _Password =TextEditingController();

final GlobalKey<FormState> formKey = GlobalKey<FormState>();

final _auth = FirebaseAuth.instance;

bool isLoad = false ;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: ModalProgressHUD(
          inAsyncCall: isLoad,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                          Gap(200),
                         Center(child: Image.asset('assets/logo/Logo1.png',width: 180,)), 
                         Gap(30), 
                         CustomField(controller: _Email, hintName: 'Enter your Email',isPassword: false,),
                         Gap(20),
                         CustomField(controller: _Password, hintName: 'Enter your Password', isPassword: true,),
                         Gap(30),
                         CustomButton(text: 'regester', color:Color(0xff1D4587),
                          ontap: () async {
                      try {
                        setState(() {
                          isLoad = true ;
                        });
                        if (formKey.currentState!.validate()) {
                           await _auth
                              .createUserWithEmailAndPassword(
                                email: _Email.text,
                                password: _Password.text,
                              );
                        }
                         Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => ChatView()),
                          );
                          setState(() {
                            isLoad = false ;
                          });
                      } catch (e) {
                        print(e);
                      }
                          }) ,
                          Gap(10),
                        GestureDetector(
                            onTap: (){
                            Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => SigninView())
                          );
                            },
                            child: CustomText(text: "go to SignIn", size: 13,color: Colors.blue.shade500,))
                        
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}