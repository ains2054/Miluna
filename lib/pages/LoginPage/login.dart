import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  //controller of the textfield
  bool _obscurePassword = true;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void dispose(){
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
  void _login(){
    String email = emailController.text;
    String password = passwordController.text;

    //to print the users input in the textfield

    print('Email: $email');
    print('Password: $password');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Log In Miluna"),
            SizedBox(height: 20,),
        
            //Input your Email
            SizedBox(
              width: 500,
              child: TextField(
                controller: emailController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                  hintText: "Enter your Email",
                ),
              ),
            ),
        
            SizedBox(height: 20,),
            //password
            SizedBox(
              width: 500,
              child: TextField(
                obscureText: _obscurePassword,
                controller: passwordController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      _obscurePassword = false;
                    });
                  }, icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility)),
                  border: OutlineInputBorder(),
                  hintText: "Enter your Password",
                ),
                      
               
              ),
            ), 
            
            SizedBox(height: 20),
        
            ElevatedButton(onPressed: (){
              _login();
            }, style: ElevatedButton.styleFrom(
               backgroundColor: Colors.cyan,
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 16),
                textStyle: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5), // Rounded corners
                      ),
              elevation: 5,                          // Shadow depth
              minimumSize: Size(200, 60),  
            ),
            child: Text("Login",
            style: TextStyle(
              color: Colors.white,
            ),),
            )
          ],
        ),
      ),
    );
  }
}