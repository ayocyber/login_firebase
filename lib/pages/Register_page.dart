import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:login_firebase/components/My_Button.dart';
import 'package:login_firebase/components/My_text_field.dart';
import 'package:login_firebase/components/square_tile.dart';
import 'package:login_firebase/services/auth_service.dart';


class RegisterPage extends StatefulWidget {
  final Function()? onTap; 
   const RegisterPage({
  super.key ,
  required this.onTap
  });

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  void signUserUp() async{

    showDialog(
    context: context, 
    builder: (context) {
      return Center(
        child: CircularProgressIndicator()
      );
    },);


    // Create this users 
   if (passwordController.text != confirmPasswordContriller.text) {
  Navigator.pop(context);
  wrongEmailMessage("Passwords don't match");
  return;
}

    try{
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: emailController.text, 
      password: passwordController.text
      );    
      if(!mounted)return;
      Navigator.pop(context);
    }on FirebaseAuthException catch(e){
      if(!mounted)return;
      Navigator.pop(context);
      wrongEmailMessage(e.code);
    }
  }

  void wrongEmailMessage(String message){
    showDialog(context: context, 
    builder: (context) {
     return AlertDialog(
        title: Text(
          message
        ),
        actions: [
          MaterialButton(onPressed: (){
         if(!mounted)return;
         Navigator.pop(context);
          }, 
          child: Text("OK"),
          )
        ],
      );
    },);
  }


  void wrongPasswordMessage(){
    showDialog(context: context, 
    builder: (context) {
    return  AlertDialog(
        title: Text("Incorrect Password"),
      );
    },);
  }

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordContriller = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              height: 25,
            ),
            SafeArea(
              child: Center(
                child: Icon(Icons.lock , 
                size: 50,
                ),
              ),
            ), 

            const SizedBox(
              height: 25,
            ),

            Text("Let's create an account for you!" , 
            style: TextStyle(
              color: Colors.grey[700],
              fontWeight: FontWeight.bold,
              fontSize: 16
            ),
            ), 

            const SizedBox(
              height: 25,
            ), 

            MyTextField(
              controller: emailController,
              hintText: "Username",
              obscureText: false,
            ), 

            const SizedBox(
              height: 10,
            ), 

            MyTextField(
              controller: passwordController, 
              hintText: "Password", 
              obscureText: true
            ),

            const SizedBox(
              height: 10,
            ),

            MyTextField(
              controller: confirmPasswordContriller, 
              hintText: "Confirm Password", 
              obscureText: true
            ),

            //  const SizedBox(
            //   height: 10,
            // ),

            // Row(
            //   mainAxisAlignment: MainAxisAlignment.end,
            //   children: [
            //     Padding(
            //       padding: const EdgeInsets.symmetric(horizontal: 25),
            //       child: Text("Forgot Password?" , 
            //       style: TextStyle(
            //         color: Colors.grey.shade700
            //       ),
            //       ),
            //     )
            //   ],
            // ) , 

            const SizedBox(
              height: 25,
            ), 

            MyButton(
              text: "Sign up",
              onTap: signUserUp,
            ),

            const SizedBox(
              height: 50,
            ),

            Row(
              children: [
                Expanded(
                  child: Divider(
                    thickness: 0.5,
                    color: Colors.grey.shade400,
                  ),
                ), 

                const SizedBox(
                  width: 10,
                ),

                Text(
                  "Or continue with"
                ),

                const SizedBox(
                  width: 10,
                ) ,
                 Expanded(
                   child: Divider(
                    thickness: 0.5,
                    color: Colors.grey.shade400,
                  ),
                 ), 
              ],
            ), 

            const SizedBox(
              height: 50,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              SquareTile(
                onTap: () => AuthService().signInWithgoogle(),
                imagePath: "lib/Pictures/Google_logo.png"),

              const SizedBox(
                width: 25,
              ),

              SquareTile(
                onTap: () {
                   
                },
                imagePath: "lib/Pictures/Apple_log.jpg")
              ],
            ), 

            const SizedBox(
              height: 50,
            ), 

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account?"
                ),
                SizedBox(
                  width: 4,
                ),
                GestureDetector(
                  onTap: widget.onTap,
                  child: Text(
                    "Login now" ,
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
