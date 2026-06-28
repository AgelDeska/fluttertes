import 'package:flutter/material.dart';

class NutritionResultPage extends StatelessWidget {
  const NutritionResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nutrition Result')),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text('Nutrition result will appear here after classification and selection.'),
        ),
      ),
    );
  }
}
