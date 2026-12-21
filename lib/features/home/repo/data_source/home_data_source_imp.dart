import 'package:news_app/core/api/api_result.dart';
import 'package:news_app/core/api/get_api.dart';
import 'package:news_app/features/home/presentation/view_model/news_model.dart';
import 'package:news_app/features/home/repo/data_source/home_data_source_interface.dart';

class HomeDataSourceImp implements HomeDataSourceInterface {
  @override
  Future<ResultApi<NewsModel>> getNews() async {
    return getApi(
      url: 'https://newsapi.org/v2/everything?q=bitcoin&apiKey=3a90f874063946eb8f6f2a8db409043c',
      fromJson: (json) => NewsModel.fromJson(json),
    );
  }
}
