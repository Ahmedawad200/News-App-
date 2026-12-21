import 'package:flutter/material.dart';
import 'package:news_app/core/model/home/home_api_cubit.dart';
import 'package:news_app/core/model/home/home_api_state.dart';
import 'package:news_app/features/details/presentation/view/details_news_screen.dart';
import 'package:news_app/features/home/presentation/view/widgets/app_bar.dart';
import 'package:news_app/features/home/presentation/view/widgets/item_card.dart';
import 'package:news_app/features/home/presentation/view_model/news_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff202020),
      appBar: const CustomAppBar(title: 'News App'),
      body: BlocBuilder<HomeCubit, ApiState<List<Article>>>(
        builder: (context, state) => switch (state) {
          ApiLoading() => const Center(child: CircularProgressIndicator()),
          ApiError(:final message) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  message,
                  style: const TextStyle(fontSize: 18, color: Colors.red),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<HomeCubit>().getNews(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
          ApiSuccess(:final data) when data.isEmpty => const Center(
            child: Text('No news found'),
          ),
          ApiSuccess(:final data) => RefreshIndicator(
            onRefresh: () => context.read<HomeCubit>().getNews(),
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 29),
              itemCount: data.length,
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: ItemCard(
                  article: data[i],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailsNews(article: data[i]),
                    ),
                  ),
                ),
              ),
            ),
          ),
        },
      ),
    );
  }
}
