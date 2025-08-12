import 'package:flutter/material.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController=PageController();
  List<String>images=[
"https://www.rollingstone.com/wp-content/uploads/2024/01/Best-Sites-for-Womenswear-1-Amazon-1.jpg?w=1024",
"https://i.pinimg.com/1200x/81/d8/88/81d888d34a4194bdbbca74e8a2b52855.jpg",
"https://www.oscarhunt.com.au/cdn/shop/files/journal11.1.jpg?v=1691471283"
  ];
  List<String>texts=[ "Buy 1 Get 1 Free - On selected T-shirts or jeans for a limited time.",
  "Flash Sale - 50% Off - Only for the next 24 hours on trending summer dresses.",
  "Season Clearance - Up to 70% off on last season’s jackets and coats.",
  "3 for EGP 500 - Pick any 3 tops for a flat EGP 500.",
  "Formal Friday Discount - Extra 20% off all suits every Friday."
  ];
  List<String>imagesoffers=[
"https://i.ebayimg.com/images/g/QbcAAOSwXBtnkoYr/s-l1600.webp",
"https://i.ebayimg.com/images/g/nwcAAOSwDgJhE6-b/s-l1600.webp",
"https://i.ebayimg.com/images/g/gskAAeSwu21oeMzC/s-l1600.webp",
"https://i.ebayimg.com/images/g/2zMAAeSwtYtn1mdF/s-l960.webp",
"https://i.ebayimg.com/images/g/YS0AAOSwMRBnrwuX/s-l1600.webp"

  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFD2DCD3),
      appBar: AppBar(backgroundColor: Colors.blueGrey,centerTitle: true,automaticallyImplyLeading: false,title:Center(
        child: Text("Our Products",style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    )
      ,body: ListView(
        children: [ Column(children: [  Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Featured Products',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold), ),
          )
        )
        ,SizedBox(
        height: 250,width: 360,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: PageView(
            controller: _pageController,
            children: [
        Stack(
          children: [ Container(color: Colors.white,
          child: Image.network(images[0],height:double.infinity,
          fit: BoxFit.cover,width: double.infinity,), 
          
          ),
         Positioned(bottom: 14,left: 15, child:Text("The Drop Casual Jackets",style: TextStyle(color: const Color.fromARGB(226, 255, 255, 255),fontSize: 17,fontWeight: FontWeight.bold),) ),
         Positioned( right: 5,bottom: 100,child: IconButton(onPressed:(){
          _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
         }, icon:Icon(Icons.arrow_forward_ios,color: Colors.white, ))
         
         )
          ]
          
        ),Stack(
          children: [ Container(color: Colors.white,
          child: Image.network(images[1], height:double.infinity ,width: double.infinity,fit: BoxFit.cover, ),
          ),
         Positioned(bottom: 14,left: 15, child:Text("Baggy Tops",style: TextStyle(color: const Color.fromARGB(226, 255, 255, 255),fontSize: 17,fontWeight: FontWeight.bold),) )
         , Positioned( right: 5,bottom: 100,child: IconButton(onPressed:(){
          _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeInOut);
         }, icon:Icon(Icons.arrow_forward_ios,color: Colors.white, ))
         ),
          Positioned( left:  5,bottom: 100,child: IconButton(onPressed:(){
            _pageController.previousPage(duration: Duration(milliseconds: 300), curve:Curves.easeInOut);
          }, icon:Icon(Icons.arrow_back_ios,color: Colors.white, ))
         
         )
          ]
          
        ),
        Stack(
          children: [ Container(color: Colors.white,
          child: Image.network(images[2], height:double.infinity ,width: double.infinity,fit: BoxFit.cover, ),
          ),
         Positioned(bottom: 14,left: 15, child:Text("Classic Lightweight Suit Jackets",style: TextStyle(color: const Color.fromARGB(226, 255, 255, 255),fontSize: 17,fontWeight: FontWeight.bold),) )
        ,
          Positioned( left:  5,bottom: 100,child: IconButton(onPressed:(){
            _pageController.previousPage(duration: Duration(milliseconds: 300), curve:Curves.easeInOut);
          }, icon:Icon(Icons.arrow_back_ios,color: Colors.white, ))
         
         )
          ]
          
        ),
          
        
        ],))
             
            
          ),Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text("Shop Our Collection",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
          ),
          GridView(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  mainAxisSpacing: 10.0,
                  crossAxisSpacing: 10
            ),
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            children: [
              
Padding(
padding: const EdgeInsets.all(8.0),
  child: Stack(
    children:[ 
      ClipRRect(
        borderRadius: BorderRadius.circular(15),
    child: Container( 
      
      width: 200,color: Colors.white,
      child: Column( crossAxisAlignment: CrossAxisAlignment.start,
        children :[ Image.network("https://i.pinimg.com/1200x/39/a7/0f/39a70ffa0981cb7a171f8619062f288b.jpg",height: 180,width: double.infinity,fit: BoxFit.cover,)
      ,Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Light Blue Baggy Boyfreind Jeans",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
      ),
      
      Padding(
        padding: const EdgeInsets.only(top: 0,left: 6),
        child: Text("EGP 1,100",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: const Color.fromARGB(255, 67, 104, 25)),),
      ),
     
       ]),
    ),
      
    ),
    Positioned(  right: 0,bottom: 4,
      
      child: IconButton(onPressed: (){
SnackBar snackBar=SnackBar(action: SnackBarAction(label: "ok", onPressed: (){}),content:Text("Item Added To The Cart") );
ScaffoldMessenger.of(context).showSnackBar(snackBar);

      }, icon: Icon(Icons.shopping_cart,color:const Color.fromARGB(255, 67, 104, 25) ),))
    ]
    
  ),
),
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Stack(
    children:[ 
      ClipRRect(
         borderRadius: BorderRadius.circular(15),
    child: Container( 
      width: 200,color: Colors.white,
      child: Column( crossAxisAlignment: CrossAxisAlignment.start,
        children: [ Image.network("https://cdn-img.prettylittlething.com/8/8/3/a/883a8ba22a7ef5b800320b4d6fe79e7b3168327f_CNM6391_1_olive_premium_linen_blend_asymmetric_button_up_waistcoat.jpg?imwidth=600",height: 180,width: double.infinity,fit: BoxFit.cover)
       , Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Olive Button Up Waistcoat",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
      ),
      
      Padding(
        padding: const EdgeInsets.only(top: 0,left: 6),
        child: Text("EGP 650",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: const Color.fromARGB(255, 67, 104, 25)),),
      ),
        ]),
    ),
      
    ),
   Positioned(  right: 0,bottom: 4,
      
      child: IconButton(onPressed: (){
SnackBar snackBar=SnackBar(action: SnackBarAction(label: "ok", onPressed: (){}),content:Text("Item Added To The Cart") );
ScaffoldMessenger.of(context).showSnackBar(snackBar);

      }, icon: Icon(Icons.shopping_cart,color:const Color.fromARGB(255, 67, 104, 25) ),))
    ]
  ),
),
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Stack(
    children:[ 
      ClipRRect(
         borderRadius: BorderRadius.circular(15),
    child: Container(
      width: 200,color: Colors.white,child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [ Image.network("https://cdn-img.prettylittlething.com/3/2/d/7/32d7e398f7e78ad0b8bf4f056c48a9b14ce6c205_cnj8256_1.jpg?imwidth=600",height: 180,width: double.infinity,fit: BoxFit.cover)
,
Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Chocolate Bodycon Dress",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
      ),
      
      Padding(
        padding: const EdgeInsets.only(top: 0,left: 6),
        child: Text("EGP 949",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: const Color.fromARGB(255, 67, 104, 25)),),
      ),
      ],),
    ),
      
    ),
   Positioned(  right: 0,bottom: 4,
      
      child: IconButton(onPressed: (){

        SnackBar snackBar=SnackBar(action: SnackBarAction(label: "ok", onPressed: (){}),content:Text("Item Added To The Cart") );
ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }, icon: Icon(Icons.shopping_cart,color:const Color.fromARGB(255, 67, 104, 25) ),))
    ]
  ),
),
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Stack(
    children:[ 
      ClipRRect(
         borderRadius: BorderRadius.circular(15),
    child: Container( 
      width: 200,color: Colors.white,child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
Image.network("https://cdn-img.prettylittlething.com/9/7/5/c/975c9c5d02740851e1cc83c21bd1591e8e0543fb_CNH6077_1_dark_grey_washed_asymmetric_frayed_detail_mid_rise_straight_leg_jeans.jpg?imwidth=600",height: 180,width: double.infinity,fit: BoxFit.cover)
      ,
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Dark Grey Straight Leg Jeans",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
      ),
      
      Padding(
        padding: const EdgeInsets.only(top: 0,left: 6),
        child: Text("EGP 1,200",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: const Color.fromARGB(255, 67, 104, 25)),),
      ),
      ],)
    ),
      
    ),
    Positioned(  right: 0,bottom: 4,
      
      child: IconButton(onPressed: (){
SnackBar snackBar=SnackBar(action: SnackBarAction(label: "ok", onPressed: (){}),content:Text("Item Added To The Cart") );
ScaffoldMessenger.of(context).showSnackBar(snackBar);

      }, icon: Icon(Icons.shopping_cart,color:const Color.fromARGB(255, 67, 104, 25) ),))
    ]
  ),
),
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Stack(
    children:[ 
      ClipRRect(
         borderRadius: BorderRadius.circular(15),
    child: Container( 
      width: 200,color: Colors.white,child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [ Image.network("https://cdn-img.prettylittlething.com/f/d/8/8/fd885173f78fa9f7be9b28772c5919aa0240c345_cnj5619_1.jpg?imwidth=600",height: 180,width: double.infinity,fit: BoxFit.cover)
,
Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Petite Cream Maxi Dress",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
      ),
      
      Padding(
        padding: const EdgeInsets.only(top: 0,left: 6),
        child: Text("EGP 1,468",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: const Color.fromARGB(255, 67, 104, 25)),),
      ),
      ],)
    ),
      
    ),
   Positioned(  right: 0,bottom: 4,
      
      child: IconButton(onPressed: (){

        SnackBar snackBar=SnackBar(action: SnackBarAction(label: "ok", onPressed: (){}),content:Text("Item Added To The Cart") );
ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }, icon: Icon(Icons.shopping_cart,color:const Color.fromARGB(255, 67, 104, 25) ),))
    ]
  ),
),
Padding(
  padding: const EdgeInsets.all(8.0),
  child: Stack(
    children:[ 
      ClipRRect( 
         borderRadius: BorderRadius.circular(15),
    child: Container( 
      width: 200,color: Colors.white,child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
Image.network("https://cdn-img.prettylittlething.com/c/c/a/0/cca045cb1255c2d6896a901b6e192fe8ae2abfba_cnj3216_1.jpg?imwidth=600",height: 180,width: double.infinity,fit: BoxFit.cover)
     ,
     Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text("Multi Floral Print Corset",style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
      ),
      
      Padding(
        padding: const EdgeInsets.only(top: 0,left: 6),
        child: Text("EGP 500",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15,color: const Color.fromARGB(255, 67, 104, 25)),),
      ),
      ],)
      
    ),
      
    ),
    Positioned(  right: 0,bottom: 4,
      
      child: IconButton(onPressed: (){
        SnackBar snackBar=SnackBar(action: SnackBarAction(label: "ok", onPressed: (){}),content:Text("Item Added To The Cart") );
ScaffoldMessenger.of(context).showSnackBar(snackBar);
      }, icon: Icon(Icons.shopping_cart,color:const Color.fromARGB(255, 67, 104, 25) ),))
    ]
  ),
)
            ],
                  
        
          
            
            )
        , Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text("Hot Offers 🔥",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
        ),
        ListView.separated(
          itemCount: 5,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (BuildContext context, int index) {

            return Stack(
              children: [ Row(children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.network(imagesoffers[index],height: 80,width: 80,fit: BoxFit.cover,)
                ),
              )
              ,
              Expanded(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(texts[index],style: TextStyle(fontSize:14,fontWeight: FontWeight.bold ),),
              )),
              Expanded(child: 
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton( style: ElevatedButton.styleFrom(backgroundColor:  Colors.blueGrey)
                  ,onPressed: (){}, child: Text("View Deal",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),),
              )
              )
              
              ], ),
             
         ] );


           },
           separatorBuilder: (context, index) {
             return Divider();
           },
            ),
        ],)
        ]
        ),

      );
  }
             
  }
          
      



  
 
  
  
