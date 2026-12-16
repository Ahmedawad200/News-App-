import 'package:flutter/material.dart';

class DetailsNews extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xff1877F2),
        centerTitle: true,
        title: Text(
          'Details News',
          style: TextStyle(
            fontSize: 22,
            fontWeight: .bold,
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}
