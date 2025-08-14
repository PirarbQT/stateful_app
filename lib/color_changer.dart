import 'dart:math';
import 'package:flutter/material.dart';

class ColorChangerState extends StatefulWidget {
  const ColorChangerState({super.key});

  @override
  State<ColorChangerState> createState() => _ColorChangerStateState();
}

class _ColorChangerStateState extends State<ColorChangerState> {
  Color _currentColor = Colors.blue;
  final List<Color> _colors = [Colors.red, Colors.green, Colors.yellow, Colors.purple];
  final _random = Random();

  @override
  void initState() {
    super.initState();
    _currentColor = Colors.blue;
  }

  void _changeColor(){
    setState(() {
       _currentColor = _colors[_random.nextInt(_colors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: _currentColor,
        alignment: Alignment.center,
        child: Text('Tap me',
        style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: FontWeight.bold),), 
      ),
    );
  }
}