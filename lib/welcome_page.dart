import 'package:flutter/material.dart';
import 'package:flutter_application_3/sign_in.dart';
import 'package:flutter_application_3/sign_up.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold( backgroundColor: Color(0xFFD2DCD3) ,
      appBar: AppBar(backgroundColor:Colors.blueGrey , title: Column(children: [  Center(child: Text("DressMeUp",style: TextStyle(fontWeight: FontWeight.bold),)),Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Your Signature Look Starts Here.",style: TextStyle(fontSize: 15,),),
      )]),toolbarHeight: 100,),
      body:Center(
        child: Column(
          children: [
         Row( mainAxisAlignment:MainAxisAlignment.center ,
         children:[
         Padding(
           padding: const EdgeInsets.all(8.0),
           child: ClipRRect(
            borderRadius: BorderRadius.circular(15), 
            child:  Container( width:180 ,height: 150, 
              child: Image.asset("assets/photo1.jpg",fit: BoxFit.cover,)
              
              )
              ),
         )
          ,
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ClipRRect(  
             borderRadius: BorderRadius.circular(15),
           child: Container( 
            width:180 ,height: 150,
            child: Image.network("https://static.vecteezy.com/system/resources/previews/022/064/182/non_2x/beautiful-woman-in-a-red-jacket-near-the-wardrobe-isolated-background-photo.jpg",
            fit: BoxFit.cover,)
            )
            ),
        )
          ])
          
        ,SizedBox(height: 10), 
        Row( 
          mainAxisAlignment: MainAxisAlignment.center   ,
          children: [ 
            ElevatedButton( 
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
              onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder:(context)=>const SignUp()));
        }, child:Text("Sign Up",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
        SizedBox(width: 20,),
         ElevatedButton( 
          style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
          onPressed: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>const SignIn()));
        }, child: Text("Sign In",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
        )
        
        )
        
        
        ]
        
        )
       
        
       ] )
      )
      
    );
      
    
  }
}