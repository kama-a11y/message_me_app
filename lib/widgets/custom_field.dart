import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomField extends StatefulWidget {
  const CustomField({super.key, required this.controller, required this.hintName, required this.isPassword});
final TextEditingController controller ;
final String hintName;
final bool isPassword;

  @override
  State<CustomField> createState() => _CustomFieldState();
}

class _CustomFieldState extends State<CustomField> {
late bool _obsecureText;
@override
  void initState() {
    _obsecureText= widget.isPassword;
    super.initState();
  }

  void togglePassword (){
    setState(() {
       _obsecureText = !_obsecureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(

              controller: widget.controller,
              cursorColor: Colors.black,
              validator:(v){
                  if( v == null || v.isEmpty){
                    return "please fill ${widget.hintName}";
                  }
                  null; 
                } ,
              style: TextStyle(color: Colors.grey.shade700,fontSize: 18),
             obscureText: _obsecureText, 
              decoration: InputDecoration(
                suffixIcon:widget.isPassword ? GestureDetector(
                  onTap: togglePassword,
                  child:_obsecureText? Icon(CupertinoIcons.eye,color: Color(0xff2FBBA9),): Icon(CupertinoIcons.eye_slash,color: Color(0xff2FBBA9),)): null ,
                hintStyle: TextStyle(
                  color: Colors.grey.shade600
                ),
                hintText:widget.hintName ,
                floatingLabelBehavior: FloatingLabelBehavior.always,
        
                enabledBorder:OutlineInputBorder(
                 borderSide: BorderSide(
                  width: 1.3,
                  color:Color(0xff2FBBA9)
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ),
                focusedBorder:OutlineInputBorder(
                 borderSide: BorderSide(
                  width: 1.3,

                  color:Color(0xff2FBBA9)
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ), 
                errorBorder:OutlineInputBorder(
                 borderSide: BorderSide(
                  width: 1.3,

                  color:Color(0xff2FBBA9)
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ) ,
                focusedErrorBorder: OutlineInputBorder(
                 borderSide: BorderSide(
                  width: 1.3,

                  color:Color(0xff2FBBA9)
                 ),
                 borderRadius: BorderRadius.circular(16) 
                ) ,
                fillColor: Colors.white,
                  filled: true
              ),
            );
  }
}