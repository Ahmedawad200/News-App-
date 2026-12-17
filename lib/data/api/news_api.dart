import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/data/models/news_model.dart';

class NewsApi {
  static Future<NewsModel> getNews() async {
    //https://newsapi.org/v2/everything?q=bitcoin&apiKey=3a90f874063946eb8f6f2a8db409043c

    Uri url = Uri.https('newsapi.org', '/v2/everything', {
      'q': 'bitcoin',
      'apiKey': '3a90f874063946eb8f6f2a8db409043c',
    });

    var respones = await http.get(url);
    var responesString = respones.body;
    var json = jsonDecode(responesString);

    ///! make a model to  convert from json to object can display it on screen

    return NewsModel.fromJson(json);
  }
}
