import 'package:flutter/material.dart';
class Screen4 extends StatelessWidget {
  const Screen4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[150],
      appBar: AppBar(
        title: Text("Home"),
        centerTitle: true,
        backgroundColor:Colors.purple ,
      ),
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("👋",style:TextStyle(fontSize: 40),),
            Text("you are in !",style:TextStyle(fontSize: 20,fontWeight: .bold),),
            Padding(padding: EdgeInsets.symmetric(horizontal: 150),
              child: Container(
                height: 40,
                width: double.infinity,
                child: MaterialButton(onPressed: (){
                  Navigator.pushNamed(context, "/");
                },
                  child: Text("LOGOUT"),
                  textColor: Colors.blue,
                  color: Colors.red,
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
