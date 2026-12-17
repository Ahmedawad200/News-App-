import 'package:flutter/material.dart';
import 'package:news_app/data/api/news_api.dart';
import 'package:news_app/data/models/news_model.dart';
import 'package:news_app/view/screens/details_news_screen.dart';
import 'package:news_app/view/widgets/app_bar.dart';
import 'package:news_app/view/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    getArticles();
  }

  List<Article>? articles = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: const CustomAppBar(title: 'News App'),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: articles!.length,
              itemBuilder: (contexr, index) => Padding(
                padding: const EdgeInsets.only(bottom: 25),
                child: ItemCard(
                  onTap: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailsNews(article: articles![index]),
                      ),
                    ),
                  },
                  article: Article(
                    title: articles![index].title,
                    author: articles![index].author,
                    urlToImage: articles![index].urlToImage,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void getArticles() async {
    var newsModel = await NewsApi.getNews();
    articles = newsModel.articles ?? [];
    setState(() {});
  }
}
