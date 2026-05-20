import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController nameController = TextEditingController();
    TextEditingController passController = TextEditingController();
    TextEditingController confirmPass = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text('Sing in Page'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText:'Enter your Name..',
                  suffixIcon: Icon(Icons.supervised_user_circle_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  suffixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: passController,
                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  suffixIcon: Icon(Icons.visibility_off),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: confirmPass,
                decoration: InputDecoration(
                  hintText: 'Enter your confirm password',
                  suffixIcon: Icon(Icons.visibility_off),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11)
                      )
                    )
                    ,onPressed: (){

                }, child: Text('Create Account')),
              ),
              const SizedBox(height: 15),
              InkWell(
                onTap: (){
                  Navigator.pop(context);
                },
                child: RichText(text: TextSpan(
                  children:[
                      TextSpan(
                        text: 'You have a Account ? ',
                      ),
                    TextSpan(
                      text: 'Login',
                      style: TextStyle(
                        color: Colors.blue
                      )
                    ),
                  ]
                )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
