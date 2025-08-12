import 'package:flutter/material.dart';
import 'package:flutter_application_3/fade_page.dart';
import 'package:flutter_application_3/home_page.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  bool hidepass=true;
  TextEditingController name=TextEditingController();
   TextEditingController email=TextEditingController();
    TextEditingController pass=TextEditingController();
     TextEditingController confirm=TextEditingController();
     final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold( backgroundColor: Color(0xFFD2DCD3),
appBar: AppBar(backgroundColor:Colors.blueGrey),
body: ListView(
  children: [ Form(
    key :_formKey,
    child: Column( children: [SizedBox(height:10), Center(child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text("Create Account",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
    )),Text('Join DressMeUp today')
    ,SizedBox(height: 30) ,Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(decoration: InputDecoration(labelText: "Full name",hintText:" Enter your full name",labelStyle:TextStyle(fontSize: 20) )
      ,validator:(value){
        if(value!=null&&value.isEmpty){
          return 'Please enter your name';
         }
        if(value!=null&&value[0]!=value[0].toUpperCase()){
        
        return 'First letter must be uppercase';}
        
      },controller: name
      ),
    ),
    Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(decoration: InputDecoration(labelText: "Email",hintText:" Enter your email",labelStyle:TextStyle(fontSize: 20) )
      ,validator: (value){
        if(value!=null&&value.isEmpty){
          return 'Please enter your email';
         }
        if(value!=null&&!value.contains("@")){
          return 'Email must include @';
        }
      
      }, controller: email,
      ),
    ),
     Padding(
       padding: const EdgeInsets.all(8.0),
       child: TextFormField(obscureText: hidepass?true:false, decoration: InputDecoration(labelText: "Password",hintText:" Enter your password",labelStyle:TextStyle(fontSize: 20),suffixIcon: IconButton(onPressed:(){
        hideeye();
       }, icon: hidepass? Icon(Icons.visibility): Icon(Icons.visibility_off)) )
       , 
       validator: (value){
        if(value!=null&&value.isEmpty){
          return 'Please enter your password';
         }
        if(value!=null&&value.length<6){
          return 'Password must be atleast 6 letters';
        }
        
       } ,controller: pass,
       ),
     ),
     Padding(
       padding: const EdgeInsets.all(8.0),
       child: TextFormField(obscureText: hidepass?true:false,decoration: InputDecoration(labelText: "Confirm Password",hintText:" Confirm your password",labelStyle:TextStyle(fontSize: 20),suffixIcon: IconButton(onPressed: (){
        hideeye();
       }, icon:hidepass? Icon(Icons.visibility):Icon(Icons.visibility_off))),
       validator: (value) {
        if(value!=null&&value.isEmpty){
          return 'Please confirm your password';
         }
         if(value!=null&&value!=pass.text){
          return 'Password do not match';
         }
         
       },controller: confirm,
       ),
     ),ElevatedButton( 
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
      onPressed: (){
      if(_formKey.currentState!.validate()){
        debugPrint("your are signed up");
        myDialog();
      }
     }, child: Text("Sign Up",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),))
     ]
         ),
  ),]
) );
  }
  hideeye(){
    hidepass=!hidepass;
    setState(() {
      
    });
  }
  Future<void> myDialog() async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Success!'),
        content: Text("Account created successfully"),
        actions: <Widget>[
          TextButton(
            child: const Text('close'),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.push(context, FadePageRoute(child:HomePage()));
            },
          ),
        ],
      );
    },
  );
}
}