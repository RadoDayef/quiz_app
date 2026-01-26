import 'package:flutter/material.dart';

class AnswerWidget extends StatelessWidget {
  final String answer;
  final bool isSelected;
  final void Function()? onTap;

  const AnswerWidget({required this.onTap, required this.answer, required this.isSelected, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: isSelected ? Colors.amber : Colors.white, borderRadius: BorderRadius.circular(12)),
        child: Text(answer, style: TextStyle(color: Colors.black, fontSize: 18)),
      ),
    );
  }
}
