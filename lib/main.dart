import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/model/home/home_api_cubit.dart';
import 'package:news_app/core/theme/app_theme.dart';
import 'package:news_app/features/home/presentation/view/screens/home_screen.dart';
import 'package:news_app/features/home/repo/repo/home_repo_imp.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => HomeCubit(HomeRepoImp())..getNews(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const HomeScreen(),
      ),
    ),
  );
}
