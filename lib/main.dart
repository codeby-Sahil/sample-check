import 'package:dululu/src/app.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Dululu());
}

class Dululu extends StatelessWidget {
  const Dululu({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: DululuApp(), debugShowCheckedModeBanner: false);
  }
}
