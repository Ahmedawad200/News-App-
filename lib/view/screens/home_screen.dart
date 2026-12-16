import 'package:flutter/material.dart';
import 'package:news_app/view/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: AppBar(
        backgroundColor: Color(0xff1877F2),
        centerTitle: true,
        title: Text(
          'News App',
          style: TextStyle(
            fontSize: 22,
            fontWeight: .bold,
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemBuilder: (contexr, index) => Padding(
                padding: const EdgeInsets.only(bottom: 25),
                child: ItemCard(
                  imageUrl: 'https://platform.theverge.com/wp-content/uploads/sites/2/2026/01/STK428_CRYPTO_3_D.jpg?quality=90&strip=all&crop=0,10.732984293194,100,78.534031413613',
                  title: 'Ledger tells Taproot users to move funds',
                  category: 'Bitcoin',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
