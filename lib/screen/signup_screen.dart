import 'package:assigment_project/cubit/auth_cubit.dart';
import 'package:assigment_project/cubit/auth_state.dart';
import 'package:assigment_project/model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController nameController = TextEditingController();
    TextEditingController passController = TextEditingController();
    TextEditingController confirmPass = TextEditingController();

    bool isVisible=true;

    final RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$');
    final fromKey = GlobalKey<FormState>();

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
          child: Form(
            key: fromKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Your Name!';
                    }
                    return null;
                  },
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: 'Enter your Name..',
                    suffixIcon: Icon(Icons.supervised_user_circle_rounded),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter Your Email here..';
                    }
                    if (!emailRegex.hasMatch(value)) {
                      return 'Please Enter Valid Email';
                    }
                    return null;
                  },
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
                StatefulBuilder(
                  builder: (context,ss) {
                    return TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please Enter a Password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at leats 6 characters';
                        }
                        return null;
                      },
                      controller: passController,
                      obscureText: isVisible,
                      decoration: InputDecoration(
                        hintText: 'Enter your password',
                        suffixIcon: IconButton(onPressed: (){
                          ss(() {
                            isVisible =!isVisible;
                          });
                        }, icon:Icon(isVisible ? Icons.visibility :Icons.visibility_off)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(11),
                        ),
                      ),
                    );
                  }
                ),
                const SizedBox(height: 15),
                StatefulBuilder(
                  builder: (context,ss) {
                    return TextFormField(
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please Enter Confirm Password';
                        }
                        if (value != passController.text) {
                          return 'Password do not match!';
                        }
                        return null;
                      },
                      controller: confirmPass,
                      obscureText: isVisible,
                      decoration: InputDecoration(
                        hintText: 'Enter your confirm password',
                        suffixIcon: IconButton(onPressed: (){
                          ss((){
                            isVisible =! isVisible;
                          });
                        }, icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off)),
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
                  child: BlocConsumer<CubitScreen, AuthCubit>(
                    builder: (context, state) {
                      if (state is LoadingAuth) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Create Account'),
                            const SizedBox(width: 15),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 5),
                              child: CircularProgressIndicator(),
                            ),
                          ],
                        );
                      }
                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.amber,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11),
                          ),
                        ),
                        onPressed: () {
                          if (fromKey.currentState!.validate()) {
                            final user = UserModel(
                              email: emailController.text,
                              name: nameController.text,
                              pass: passController.text,
                            );
                            context.read<CubitScreen>().resisterUser(
                              user,
                              passController.text,
                            );
                          }
                        },
                        child: Text('Create Account'),
                      );
                    },
                    listener: (context, state) {
                      if (state is LoadedAuth) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Account Created 🎉'),
                            backgroundColor: Colors.green,
                          ),
                        );
                        Navigator.pop(context);
                      }
                      if (state is ErrorAuth) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.errorMsg),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(height: 15),
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: 'You have a Account ? ',style: TextStyle(color: Colors.black)),
                        TextSpan(
                          text: 'Login',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
