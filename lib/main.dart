import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {

   MyApp({super.key});

  List etud = [
    {"nom": "Hicham", "prénom": "walid", "age": 20},
    {"nom": "ahmed", "prénom": "aaa", "age": 30},
    {"nom": "reda", "prénom": "bocieri", "age": 2},
  ];
  @override
  Widget build(BuildContext context) {
    
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(backgroundColor: Colors.brown,),
        body: /*ListView(
          scrollDirection: Axis.vertical,
          children: [
            Container(color: Colors.blue, width: 250, height: 300 ,child:Text( etud[0] ["nom"],)),
            Container(
              color: const Color.fromARGB(255, 255, 255, 255),
              width: 250,
              height: 300,
              child:Text( etud[1] ["nom"],)
            ),
            Container(
              color: const Color.fromARGB(255, 243, 33, 58),
              width: 250,
              height: 300,
              child:Text( etud[2] ["nom"],)
            ),
          ],
        ),*/
        ListView.builder( itemCount: etud.length,
        itemBuilder: (context, index) {
          return Container(
child: Text("${etud[index]["nom"] } ${etud[index]["prénom"] } ${etud[index]["age"] } "),
          );
        },
        
        )

      ),
    );
  }
}
