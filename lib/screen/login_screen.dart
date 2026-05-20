import 'package:assigment_project/screen/signup_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passController = TextEditingController();
    bool isVisible=true;
    return Scaffold(
      appBar: AppBar(
        title: Text('Login page'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    Text('Please enter your email');
                  }
                  return null;
                },
                controller: emailController,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  suffixIcon: Icon(Icons.email),
                  hintText: 'Enter Your Email',
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              StatefulBuilder(
                builder: (context,ss) {
                  return TextFormField(
                    controller: passController,
                    keyboardType: TextInputType.number,
                    obscureText: isVisible,
                    decoration: InputDecoration(
                      suffixIcon: IconButton(onPressed: (){
                        ss((){
                          isVisible= !isVisible;
                        });
                      }, icon: Icon(isVisible ? Icons.visibility_off : Icons.visibility)),
                      hintText: 'Enter Your Password',
                      labelText: 'Password',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                      ),
                    ),
                  );
                }
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.white,
                    shape:RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                    elevation: 5
                  ),onPressed: () {}, child:Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.supervised_user_circle),
                  const SizedBox(
                    width: 15,
                  ),
                  Text('Login')
                ],)),
              ),
              const SizedBox(
                height: 15,
              ),
              InkWell(
                onTap: (){
                  Navigator.push(context,MaterialPageRoute(builder: (context)=>SignupScreen()));
                },
                child: RichText(text: TextSpan(
                    children:[
                      TextSpan(
                        text: "You have don't Account ? ",
                      ),
                      TextSpan(
                          text: 'Create Account',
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
