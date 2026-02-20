import 'dart:math';

import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  final String x = "36";
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: LaWidget(inherited: x)),
    );
  }
}

class LaWidget extends StatefulWidget {
  final String inherited;
  const LaWidget({super.key, required this.inherited});

  @override
  State<LaWidget> createState() => _ElState();
}

class _ElState extends State<LaWidget> {
  late String initValue;

  @override
  void initState() {
    super.initState();
    initValue = widget.inherited;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          initValue = valueAdder(initValue);
        });
      },
      child: ButtoX(content: initValue),
    );
  }
}

String valueAdder(String input) {
  Random randy = Random();
  String output = "$input and $randy";
  return output;
}

class ButtoX extends StatelessWidget {
  final String content;
  const ButtoX({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: 192),
      child: Container(
        width: 204,
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: ShapeDecoration(
          color: const Color(0xFF6236FF),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          shadows: [
            BoxShadow(
              color: Color(0x28362B73),
              blurRadius: 8,
              offset: Offset(0, 2),
              spreadRadius: 0,
            ),
            BoxShadow(
              color: Color(0x28362B73),
              blurRadius: 12,
              offset: Offset(0, 4),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 8,
          children: [
            SizedBox(
              width: 156,
              child: Text(
                content,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white /* Colors-Neutral-White */,
                  fontSize: 16,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w500,
                  height: 1.50,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
