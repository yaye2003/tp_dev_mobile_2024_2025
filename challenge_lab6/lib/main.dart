import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return /*Scaffold(
      body: Center(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topRight,end: Alignment.bottomLeft,
            colors: 
            [Colors.red,
            Colors.blue])
          ),
        ),
      ),
    ); */
   /* Scaffold(
      body: Center(
        child: Container(
          height: 200,
          width: 400,
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.deepOrange.shade900,
              width: 3,
            ),
           // borderRadius: BorderRadius.circular(20),
            color: Colors.deepOrange[100],
          ),
        ),
      ),
    ); */
   /* Scaffold(
      backgroundColor: Colors.grey[100],
      body: Container(
        width: double.infinity,
        height: 500,
        decoration: BoxDecoration(
          image: DecorationImage(
          image:NetworkImage("https://bit.ly/3VBAIIg"),
          fit: BoxFit.cover
        ),
      ),
    )); */

    /*Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: Container(
        width: 500,
        height: 500,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          image: DecorationImage(
          image:NetworkImage("https://bit.ly/3VBAIIg"),
          fit: BoxFit.cover
        ),
      ),
    ))); */

   /* Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.only(top: 200,left: 100),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image:NetworkImage("https://bit.ly/3VBAIIg"),
          fit: BoxFit.cover
      ),
      ),
      child: const Text("Les palmiers",style: TextStyle(color: Colors.white,
      fontSize: 40,
      fontWeight:FontWeight.w300),)
      ); */

       Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight,end: Alignment.bottomLeft,
            colors: 
            [Colors.white,
            Colors.blueAccent])),
            child: Center(
              child: Container(
                height: 400,
                width: 400,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(begin: Alignment.topCenter,end: Alignment.bottomCenter,
            colors: 
            [Colors.white10,
            Colors.white24]),
            border: Border.all(color: Colors.white),),
            alignment: Alignment.center,
            child: const Text("Degrades",
            style: TextStyle(color:Colors.white,fontSize: 40,fontWeight: FontWeight.w900 ),),
              ),
            ),
            
            
            );
  }
}