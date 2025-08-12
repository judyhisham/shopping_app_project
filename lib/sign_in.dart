import 'package:flutter/material.dart';
import 'package:flutter_application_3/home_page.dart';

import 'fade_page.dart' show FadePageRoute;

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  bool hidep=true;
  TextEditingController emaill=TextEditingController();
  TextEditingController passs=TextEditingController();
  final _formKey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD2DCD3),
appBar: AppBar(backgroundColor:Colors.blueGrey),
body:ListView(children: [
   Form(
    key: _formKey,
    child: Column(
       children: [
        SizedBox(height: 10) ,Padding(
  padding: const EdgeInsets.all(8.0),
  child: Text("Welcome Back",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold)),
),Text('Sign in to DressMeUp') , Padding(
  padding: const EdgeInsets.all(8.0),
  child: TextFormField( 
validator: (value) {
  if(value!=null&&value.isEmpty){
    return 'Email is required';
  }
  if(value!=null&&!value.contains("@")){
    return 'Email must include @';
  }
},controller: emaill
    ,decoration: InputDecoration(labelText: 'Email',hintText: "Enter your Email",labelStyle: TextStyle(fontSize: 20)),),
),
Padding(
  padding: const EdgeInsets.all(8.0),
  child: TextFormField( 
    validator: (value) {
       if(value!=null&&value.isEmpty){
    return 'Password is required';
  }
  if(value!=null&&value.length<6){
    return 'Password must be atleast 6 letters';
  }
    },controller: passs
     ,obscureText: hidep?true:false  ,decoration:InputDecoration(suffixIcon: IconButton(onPressed: (){
    hide();
  }, icon:hidep? Icon(Icons.visibility):Icon(Icons.visibility_off)),labelText: 'Password',hintText: "Enter your Password",labelStyle: TextStyle(fontSize: 20))
  
  ),
)
   , ElevatedButton( 
    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
    onPressed: (){
if(_formKey.currentState!.validate()){
  myDialog();
}

   }, child: Text("Sign In",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),))   ]
    ),
   )
    ]
)
     );
    
    
  }
  hide(){
hidep=!hidep;
setState(() {
  
});
  }
  Future<void> myDialog() async {
  return showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text('Welcome!'),
        content: Text("Account signed-in successfully"),
        actions: <Widget>[
          TextButton(
            child: const Text('close'),
            onPressed:(){
  Navigator.pop(context);
      Navigator.push(
      context,
      FadePageRoute(child: HomePage()), // Replace NewPage() with your target page widget
    );
  
            }, 
            
        ), 
        ],
      );
    },
  );
}
    
}
   
