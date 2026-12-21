//import 'dart:convert';
//import 'dart:io';

//import 'package:http/http.dart' as http;
import 'package:news_app/core/api/api_result.dart';
import 'package:news_app/core/api/get_api.dart';
import 'package:news_app/features/home/presentation/view_model/news_model.dart';

class NewsApi {
  static Future<ResultApi<NewsModel>> getNews() async {
    return getApi(
      url: 'https://newsapi.org/v2/everything?q=bitcoin&apiKey=3a90f874063946eb8f6f2a8db409043c',
      fromJson: (json) => NewsModel.fromJson(json),
    );
  }
}

//https://newsapi.org/v2/everything?q=bitcoin&apiKey=3a90f874063946eb8f6f2a8db409043c
/* try {
      Uri url = Uri.https('newsapi.org', '/v2/everything', {
        'q': 'bitcoin',
        'apiKey': '3a90f874063946eb8f6f2a8db409043c',
      });

      var respones = await http.get(url);
      if (respones.statusCode >= 200 && respones.statusCode < 300) {
        var responesString = respones.body;
        var json = jsonDecode(responesString);

        ///! make a model to  convert from json to object can display it on screen
        return Success(NewsModel.fromJson(json));
      } else {
        return Error('Error from server.  try again.....');
      }
    } on SocketException {
      return Error('Error from internet.  try again.....');
    } catch (e) {
      return Error('Error $e');
    }*/
