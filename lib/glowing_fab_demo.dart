import 'package:flutter/material.dart';

class GlowingFabDemo extends StatefulWidget {
  const GlowingFabDemo({super.key});

  @override
  State<GlowingFabDemo> createState() => _GlowingFabDemoState();
}

class _GlowingFabDemoState extends State<GlowingFabDemo> with SingleTickerProviderStateMixin{

  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(seconds: 2))..repeat(reverse: true);
    _animation = Tween<double>(begin: 8.0,end: 4.0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      floatingActionButtonLocation:FloatingActionButtonLocation.centerDocked,
      floatingActionButton: AnimatedBuilder(animation: _animation, builder: (context, child) => Transform.scale(
        scale: 1 + (_animation.value/40),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.cyanAccent.withOpacity(0.8),
                blurRadius: _animation.value
              )
            ]
          ),
          child: child,
        ),
      ),
      child: FloatingActionButton(onPressed: (){},backgroundColor: Colors.black,child: Icon(Icons.add,color: Colors.white,),),
      ),
    );
  }
}
