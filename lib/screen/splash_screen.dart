import 'dart:async';
import 'package:assigment_project/screen/add_task_edit_screen.dart';
import 'package:assigment_project/screen/login_screen.dart';
import 'package:assigment_project/service/firestore_services.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const Duration second = Duration(seconds: 2);

  @override
  void initState() {
    super.initState();
    userLogin();
  }

  Future<void> userLogin() async {
    final prefs = await SharedPreferences.getInstance();
    await Future.delayed(second);

    if (!mounted) return;

    var login = prefs.getString(FirebaseRepository.prefKey);
    final isLogin = login != null && login.isNotEmpty;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => isLogin ? const AddTaskEditScreen() : const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FlutterLogo(size:65),
              const SizedBox(height: 20),
              Text('Test Page',style: TextStyle(fontSize: 20,color: Colors.amber),),
              SizedBox(height: 45,),
              CircularProgressIndicator(strokeWidth: 4,)
            ],
          ),
        ),
      ),
    );
  }
}
