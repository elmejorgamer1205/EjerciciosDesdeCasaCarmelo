import 'package:flutter/material.dart';
import 'godzilla_post.dart';

void main() {
  runApp(const Maingodzilla());
}

class Maingodzilla extends StatelessWidget {
  const Maingodzilla({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GodzillaPost(),
    );
  }
}