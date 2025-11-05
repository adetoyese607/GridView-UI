// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
     
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
 
 List<String> listitem  =[
  'assets/image.jpg',
   'assets/five.jpg',
    'assets/four.jpeg',
     'assets/two.jpg',
      'assets/three.jpeg',
       'assets/image.jpg',
        'assets/five.jpg',
         'assets/two.jpg',

];

 late  List<Widget> itemWidget = listitem.map((item){
  return Card(
    color: Colors.transparent,
    elevation: 0,
          child: Container(
            // child: Text(item),
            // padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(image: AssetImage(item), fit: BoxFit.cover)
            ),
            child: Transform.translate(
              offset: Offset(50, -50),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 60, vertical: 60),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  
                  color: Colors.white
                ),
                        // color: Colors.white,
                        child: Icon(Icons.bookmark_border),
              ),
            ),
          ),
         );
}).toList();
  

  @override
  Widget build(BuildContext context) {
  
    return Scaffold(
      backgroundColor: Colors.grey[600],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Icon(Icons.menu, color: Colors.white,),
        title: Text('Home', style: TextStyle(color: Colors.white),),
        centerTitle:true,
        actions: [
          Padding(
            padding: EdgeInsets.all(10),
          child: Container(
              width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(10)
            ),
            child: Center(child: Text('0', style: TextStyle(color: Colors.white),)),
            // color: Colors.red,
          ),
            // decoration: ,
          )
        ],
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                 image: DecorationImage(image: AssetImage('assets/image.jpg'),
                fit: BoxFit.cover
                 )
                ),
                child: Container(
                decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    begin: Alignment.bottomRight,
                    colors: [
                    Colors.black.withOpacity(.4),
                    Colors.black.withOpacity(.2),
                  ])
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text('Lifestyle Sale', style: TextStyle(color: Colors.white, fontSize: 35, fontWeight: FontWeight.bold),),
                  SizedBox(height: 30,),
                  Container(
                    height: 50,
                   
                    margin: EdgeInsets.symmetric(horizontal: 40),
                    decoration: BoxDecoration(
                       color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
        
                    ),
                    child: Center(child: Text('Shop Now', style: TextStyle(color: Colors.grey[900], fontSize: 14, fontWeight: FontWeight.bold),)),
                  ),
                  SizedBox(height: 30,),
                  ],
                )
                ),
                
              ),

             Expanded(child: 
            GridView.count(
              crossAxisCount: 2,
          mainAxisSpacing: 20,
          crossAxisSpacing: 20,
         children: itemWidget
            )
            )
              
            ],
          ),
        ),
      )
    );
  }
}
