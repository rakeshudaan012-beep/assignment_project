import 'package:flutter/material.dart';

class AddTaskEditScreen extends StatelessWidget {
  const AddTaskEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Api Trigger'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
    );
  }
}
