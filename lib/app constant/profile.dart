import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:tipsu_user_app/Presntation/Dialog/CustomDialog.dart';

import '../Presntation/Cart/ui/cart_bottom_sheet.dart';

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isContainerVisible = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggleVisibility() {
    setState(() {
      isContainerVisible = !isContainerVisible;
      if (isContainerVisible) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated Container Demo'),
      ),
      body: Align(
        alignment: Alignment.centerRight,
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          width: isContainerVisible ? 100.w : 0,
          height: 100,
          color: Colors.blue,
          child: Center(
            child: Text(
              'Container Content',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          toggleVisibility();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
