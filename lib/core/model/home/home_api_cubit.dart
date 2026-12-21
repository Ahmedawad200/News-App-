import 'package:news_app/core/api/api_result.dart';
import 'package:news_app/core/model/home/home_api_state.dart';

import 'package:news_app/features/home/presentation/view_model/news_model.dart';
import 'package:news_app/features/home/repo/repo/home_repo_interface.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<ApiState<List<Article>>> {
  final HomeRepoInterface _repo;

  HomeCubit(this._repo) : super(const ApiLoading());

  Future<void> getNews() async {
    emit(const ApiLoading());

    final result = await _repo.getNews();
    if (isClosed) return;

    switch (result) {
      case Success<NewsModel>(:final data):
        emit(ApiSuccess(data.articles ?? []));
      case Error<NewsModel>(:final errorMessage):
        emit(ApiError(errorMessage));
    }
  }
}
