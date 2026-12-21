import 'package:news_app/core/api/api_result.dart';
import 'package:news_app/features/home/presentation/view_model/news_model.dart';

abstract class HomeDataSourceInterface {
  Future<ResultApi<NewsModel>> getNews();
}
