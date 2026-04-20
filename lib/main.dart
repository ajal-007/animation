import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: SizeAnimationPage(),
    );
  }
}

class SizeAnimationPage extends StatefulWidget {
  const SizeAnimationPage({super.key});

  @override
  State<SizeAnimationPage> createState() => _SizeAnimationPageState();
}

class _SizeAnimationPageState extends State<SizeAnimationPage> {

  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Size Animation")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          // Animated Container
          Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              width: isExpanded ? 250 : 100,
              height: isExpanded ? 250 : 100,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Button
          ElevatedButton(
            onPressed: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            child: const Text("Animate Size"),
          ),
        ],
      ),
    );
  }
}