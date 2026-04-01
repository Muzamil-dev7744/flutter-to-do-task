import 'package:flutter/material.dart';

class EmptyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "No Tasks Yet 😴",
        style: TextStyle(fontSize: 18),
      ),
    );
  }
}