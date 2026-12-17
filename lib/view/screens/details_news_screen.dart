import 'package:flutter/material.dart';
import 'package:news_app/view/widgets/app_bar.dart';

class DetailsNews extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: const CustomAppBar(title: 'Details News'));
  }
}
