import 'package:flutter/material.dart';


void main(List<String> args) {
  runApp(const MyWidget());
}


class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChangePosition(),
    );
  }
}
class ChangePosition extends StatefulWidget {
  const ChangePosition({super.key});

  @override
  State<ChangePosition> createState() => _ChangePositionState();
}

class _ChangePositionState extends State<ChangePosition> with SingleTickerProviderStateMixin {

  late AnimationController _animationController;
  late Animation<double> _animation;
  late Animation<Color?> _colorAnimation;

  bool _isLeft = true;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.8, end: 3).animate(_animationController);
    _colorAnimation = ColorTween(
  begin: Colors.red,
  end: Colors.blue,
).animate(_animationController);
  }

  void _togglePosition() {
    if (_isLeft) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
    _isLeft = !_isLeft;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Change Position'),
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(_animation.value, 0),
              child: ElevatedButton(
                onPressed: _togglePosition,
                child: Text('Move',style: TextStyle(color: _colorAnimation.value),),
              ),
            );
          },
        ),
      ),
    );
  }
}