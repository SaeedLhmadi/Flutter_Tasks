import 'dart:typed_data';

import 'package:flutter/material.dart';

void main() {
  runApp(ElectornicSobha());
}

class ElectornicSobha extends StatefulWidget {

  State<ElectornicSobha> createState() => ElectornicSobhaState();
}

class ElectornicSobhaState extends State<ElectornicSobha> {

  String currentStatus = "انقر على الذكر";
  int counter = 0;

  void refreshStatus(String ziker) {
    setState(() {
      currentStatus = ziker;
      counter++;
    });
  }


  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          centerTitle: true,
          title: Text("اذكر الله"),
          backgroundColor: Colors.white,
          titleTextStyle: TextStyle(fontSize: 25,color: Colors.blue,fontWeight: FontWeight.bold),
        ),

        body:
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              color: Colors.white,
              width: 120,
              height: 50,
              child:Text(currentStatus,style: TextStyle(fontSize: 20),) ,
            ),
            SizedBox(height: 20,),
            Container(
              alignment: Alignment.center,
              width: 50,
              height: 50,
              child: Text("$counter",style:TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
            )
          ],
        ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                MaterialButton(

                    color:Colors.white,
                    textColor: Colors.black,
                    minWidth: 100,
                    height: 35,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),

                    onPressed: (){refreshStatus("الله أكبر");},
                    child: Text("الله أكبر",style: TextStyle(fontSize: 20),),

                ),
                SizedBox(width: 10,),
                MaterialButton(

                  color:Colors.white,
                  textColor: Colors.black,
                  minWidth: 100,
                  height: 35,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  onPressed: (){refreshStatus("الحمدلله");},
                  child: Text("الحمدلله",style: TextStyle(fontSize: 20),),

                ),

                SizedBox(width: 10,),
                MaterialButton(

                  color:Colors.white,
                  textColor: Colors.black,
                  minWidth: 100,
                  height: 35,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),

                  onPressed: (){refreshStatus("سبحان الله");},
                  child: Text("سبحان الله",style: TextStyle(fontSize: 20),),

                ),
              ],
            )
          ]
        ),
        ),
         );
  }


}