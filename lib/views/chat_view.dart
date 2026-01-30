
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:message_me/views/welcome_view.dart';
import 'package:message_me/widgets/custom_luckiest_text.dart';
import 'package:message_me/widgets/custom_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final _fireStore =FirebaseFirestore.instance;
 late User signedInUser;
class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
 
 final _auth = FirebaseAuth.instance;
 final TextEditingController _message = TextEditingController();

@override
  void initState() {
    super.initState();
    getCurrentUser();
  }
 void getCurrentUser(){
  try {
    final user = _auth.currentUser;
    if(user != null){
      signedInUser = user;
      print(signedInUser.email);
      

    }
  } catch (e) {
    print(e);
  }
 }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffD4E1DF),
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Color(0xff2FBBA9),
        leading: GestureDetector(
          onTap: (){

            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => WelcomeView()),
              );
            }

          },
          child: Icon(Icons.arrow_back,color: Colors.white,)),
        title: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/logo/Logo1.png',width: 40,),
              Gap(5),
              CustomLuckiestText(text: 'Chat', size: 20,color: Colors.white,),
              Gap(20)
            ],
          ),
        ),
        actions: [
          GestureDetector(
            onTap: () {
              if (Navigator.canPop(context)) {
               _auth.signOut();
            Navigator.pop(context,);
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => WelcomeView()),
              );
            }
              
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.close,color: Colors.white,),
            ))
        ],
      ),

    body: Center(child:MessageStreamBuilder() ),


      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 25,horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(

              controller:_message,
              cursorColor:Color(0xff1D4587),
              validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Please enter some text';
                          }
                          return null; // Return null if the input is valid
                        },
              style: TextStyle(color: Colors.grey.shade700,fontSize: 18),
            
              decoration: InputDecoration(
                suffixIcon:GestureDetector(
                  onTap: (){
                    _fireStore.collection('Messages').add({
                      'text':_message.text,
                      'sender':signedInUser.email,
                      'time' :FieldValue.serverTimestamp()
                    });
                    _message.clear();
                  },
                  child: Icon(Icons.telegram,color: Color(0xff2FBBA9),size: 38,)),
                hintStyle: TextStyle(
                  color: Colors.grey.shade600
                ),
                hintText: 'Type your message here ...',
                floatingLabelBehavior: FloatingLabelBehavior.always,
        
                enabledBorder:OutlineInputBorder(
                 borderSide: BorderSide(
                  width: 2,
                  color:Colors.white
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ),
                focusedBorder:OutlineInputBorder(
                 borderSide: BorderSide(
                  width: 2,

                  color:Colors.white
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ), 
                errorBorder:OutlineInputBorder(
                 borderSide: BorderSide(
                  width:2,

                  color:Colors.white
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ) ,
                focusedErrorBorder: OutlineInputBorder(
                 borderSide: BorderSide(
                  width: 2,

                  color:Colors.white
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ) ,
                fillColor: Color(0xffD4E1DF),
                  filled: true
              ),
            ),          // Gap(20),
        
          ],
        ),
      ),
    );
  }
}
class MessageStreamBuilder extends StatelessWidget {
  const MessageStreamBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _fireStore.collection('Messages').orderBy('time').snapshots(),
       builder: (context,snapshot){
        List<MessageLine> messageWidgets =[];
        if (snapshot.hasError) {
    return Center(child: Text('there is error : ${snapshot.error}'));
  }
  if (snapshot.connectionState == ConnectionState.waiting) {
    return Center(child: CircularProgressIndicator(
      color:Color(0xff1D4587) ,
    )); 
  }
  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
    return Center(child: Text('No messages yet.'));
  }
        final messages = snapshot.data!.docs;
        for(var message in messages){
          final messageText = message.get('text');
          final messageSender = message.get('sender');
          final currentUser = signedInUser.email ;
          final messageWidget = MessageLine(text:  messageText, sender:messageSender, isMe: currentUser == messageSender,);
          messageWidgets.add(messageWidget);
        }
        
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 8),
          child: Expanded(
            child: ListView(
              
              physics: BouncingScrollPhysics(),
              children: messageWidgets,),
          ),
        );
       });
  }
}

class MessageLine extends StatelessWidget {
  const MessageLine({super.key, required this.text, required this.sender, required this.isMe});
final String text ;
final String sender ;
final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        crossAxisAlignment:isMe ? CrossAxisAlignment.start :  CrossAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color:isMe ? Color(0xff1D4587): Colors.white,
              borderRadius:isMe ?BorderRadius.only( topRight:Radius.circular(16),bottomLeft:Radius.circular(16),bottomRight: Radius.circular(16) )
              :BorderRadius.only( topLeft:Radius.circular(16),bottomLeft:Radius.circular(16),bottomRight: Radius.circular(16) )),
            
             child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomText(text: sender, size: 14,color:Color(0xff2FBBA9) ,),
                Gap(10),
                CustomText(text: text, size: 14,color:isMe ?Colors.white : Colors.grey.shade800 ,),
          
              ],
             ),
          ),
        ],
      ),
    );
  }
}