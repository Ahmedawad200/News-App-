import 'package:news_app/core/api/api_result.dart';

import 'package:news_app/features/home/data/api/news_api.dart';
import 'package:news_app/features/home/presentation/view_model/news_model.dart';
import 'package:news_app/features/home/repo/repo/home_repo_interface.dart';

class HomeRepoImp implements HomeRepoInterface {
  @override
  Future<ResultApi<NewsModel>> getNews() => NewsApi.getNews();
}
