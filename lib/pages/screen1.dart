import 'package:flutter/material.dart';
class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[150],
      body: Container(
      width: double.infinity,
       child:  Column(
         mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.map,size: 100,color: Colors.purple,),
            SizedBox(height: 20),
            Text("Hello!",style: TextStyle(fontSize: 30,fontWeight: .bold),),
            SizedBox(height: 20),
            Text("Best place to write life stories and share your journey experience ",style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
            Padding(padding: EdgeInsets.symmetric(horizontal: 70),
              child: Container(
                height: 40,
                width: double.infinity,
                child: MaterialButton(onPressed: (){
                  Navigator.pushNamed(context, "/scr2");
                },
                  child: Text("LOGIN"),
                  textColor: Colors.white,
                  color: Colors.purple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    side: BorderSide(
                      color: Colors.purple,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(padding: EdgeInsets.symmetric(horizontal: 70),
              child: Container(
                height: 40,
                width: double.infinity,
                child: MaterialButton(onPressed: (){
                  Navigator.pushNamed(context, "/scr3");
                },
                  child: Text("SIGNUP"),
                  textColor: Colors.purple,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                    side: BorderSide(
                      color: Colors.purple,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
