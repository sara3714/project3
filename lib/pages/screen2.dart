import 'package:flutter/material.dart';
class Screen2 extends StatelessWidget {
  Screen2({super.key});
  final GlobalKey<FormState> mykey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[150],
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back),),
      ),
      body: Form(
        key: mykey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome!",style: TextStyle(fontSize: 50,fontWeight: .bold),),
            Text("Sign in to continue",style: TextStyle(color: Colors.grey),),
            SizedBox(height: 40),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (val){
                if(val == null || val.isEmpty){
                  return "email is required";
                }
                bool emailValid = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(val);                if(!emailValid){
                  return"The email format is incorrect";
                }
                return null;
              },
              decoration: InputDecoration(
                fillColor: Colors.grey[200],
                filled: true,
                prefixIcon:Icon(Icons.email),
                labelText: "Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              obscureText: true,
              validator: (val){
                if(val == null || val.isEmpty){
                  return"password is required";
                }
                if(val.length<8){
                  return"password must be at least 8 charcters long";
                }
                return null ;
              },
              decoration:  InputDecoration(
                fillColor: Colors.grey[200],
                filled: true,
                prefixIcon:Icon(Icons.lock_outline),
                labelText: "Password",
                suffixIcon: Icon(Icons.visibility_off_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              alignment: Alignment.centerRight,
              child: Text("Forget password ? ", style: TextStyle(color: Colors.purple,fontWeight: .bold),),
            ),
            SizedBox(height: 20),
            Padding(padding: EdgeInsets.symmetric(horizontal: 70),
              child: Container(
                height: 40,
                width: double.infinity,
                child: MaterialButton(onPressed: (){
                  Navigator.pushNamed(context, "/scr4");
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
            Row(
              children: [
                Expanded(
                  child:Divider(thickness: 1,color: Colors.grey,),
                ),
                Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text("or social media login", style: TextStyle(color: Colors.grey,fontWeight: .bold),),
                ),
                Expanded(
                    child:Divider(thickness: 1,color: Colors.grey,), 
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.facebook_outlined,color: Colors.blue,),
                Icon(Icons.facebook_outlined,color: Colors.blue,),
                Icon(Icons.apple_outlined),
              ],
            ),
            SizedBox(height: 40),
            Row(
              children: [
                Text("Don't have account"),
                MaterialButton(onPressed: (){
                  Navigator.pushNamed(context, "/scr3");
                },
                  child: Text("Sign up ",style: TextStyle(color: Colors.purple,fontWeight: .bold),),
                ),
              ],
            )
          ],
        ),),
    );
  }
}
