import 'package:flutter/material.dart';
class Screen3 extends StatelessWidget {
  Screen3({super.key});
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
            Text("Hi!",style: TextStyle(fontSize: 50,fontWeight: .bold),),
            Text("Create a new account ",style: TextStyle(color: Colors.grey),),
            SizedBox(height: 40),
            TextFormField(
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: (val){
                if(val == null||val.isEmpty){
                  return" username is required";
                }
                if(val.length<3){
                  return"username must be at least 3 charcters long";
                }
                return null ;
              },
              decoration: InputDecoration(
                fillColor: Colors.grey[200],
                filled: true,
                prefixIcon:Icon(Icons.person),
                labelText: "username",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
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
            SizedBox(height: 30),
            Padding(padding: EdgeInsets.symmetric(horizontal: 70),
              child: Container(
                height: 40,
                width: double.infinity,
                child: MaterialButton(onPressed: (){
                  Navigator.pushNamed(context, "/scr4");
                },
                  child: Text("Sign up"),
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
            SizedBox(height: 30),
            Row(
              children: [
                Text("already have an account"),
                MaterialButton(onPressed: (){
                  Navigator.pushNamed(context, "/scr2");
                },
                  child: Text("Sign in ",style: TextStyle(color: Colors.purple,fontWeight: .bold),),
                ),
              ],
            )
          ],
        ),),
    );
  }
}
