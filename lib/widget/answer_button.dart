import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  const AnswerButton({super.key, required this.onTap, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          backgroundColor: const Color.fromARGB(255, 33, 9, 95),
          foregroundColor: Colors.white,
          shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        child: Text(text, textAlign: TextAlign.center),
      ),
    );
  }
}
