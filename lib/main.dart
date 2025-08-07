import 'package:flutter/material.dart';
import "dart:math";

import 'package:fortune_cookie/providers/FortuneModel.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(ChangeNotifierProvider(create: (context)=>FortuneModel(),
  child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MyHomePage() );
  }
}

class MyHomePage extends StatefulWidget {
   MyHomePage({super.key});

 


  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
 
  @override
  Widget build(BuildContext context) {
   final fortune=Provider.of<FortuneModel>(context);
    return Scaffold(
      appBar: AppBar(
       foregroundColor: Colors.white,
        backgroundColor:const Color.fromARGB(255, 7, 37, 210) ,
     centerTitle: true,
        title: Text("FortuneCookie App",
),
     elevation: 4.0,
     shadowColor: Colors.black54,
      ),
      body: Center(
      
        child: Column(
          
         
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Image.asset('assets/images/cookie.png',
            width: 250,
            height: 200,
            fit: BoxFit.cover,),  
            Card(
              child:Padding(padding:  EdgeInsets.all(16.0),
              child: Text(fortune.currentFortune,
              style: Theme.of(context).textTheme.headlineMedium,
            )),elevation:4.0,
            )
              ,ElevatedButton(onPressed:()=>fortune.getNew(),style: ElevatedButton.styleFrom(
    backgroundColor: const Color.fromARGB(255, 21, 70, 230), // Button background color
    foregroundColor: Colors.white, //text color
    minimumSize: Size(200, 50)
  ) ,child: Text("get fortune",style: TextStyle(fontSize: 22,fontWeight:FontWeight.bold)))   
          ],
        ),
      )
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _randomfortune,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      ) // This trailing comma makes auto-formatting nicer for build methods.
    ;
  }
}
