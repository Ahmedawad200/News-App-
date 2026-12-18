import 'package:flutter/material.dart';
import 'package:news_app/core/api/api_result.dart';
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
  bool isLoading = true;
  String? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: const CustomAppBar(title: 'News App'),

      body: isLoading
          ? _loadingView()
          : error != null
          ? _errorView()
          : _successView(),
    );
  }

  Widget? _successView() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsetsGeometry.only(top: 29),
            itemCount: articles!.length,
            itemBuilder: (contexr, index) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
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
    );
  }

  Widget? _loadingView() {
    return Center(child: CircularProgressIndicator());
  }

  Widget? _errorView() {
    return Center(
      child: Text(error!, style: TextStyle(fontSize: 25, color: Colors.red)),
    );
  }

  void getArticles() async {
    final result = await NewsApi.getNews();
    switch (result) {
      case Success<NewsModel>():
        articles = result.data.articles ?? [];
      case Error<NewsModel>():
        error = result.errorMessage;
    }
    isLoading = false;

    setState(() {});
  }
}
