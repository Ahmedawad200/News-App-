import 'package:flutter/material.dart';
import 'package:news_app/features/home/presentation/view/widgets/app_bar.dart';
import 'package:news_app/features/home/presentation/view_model/news_model.dart';

class DetailsNews extends StatelessWidget {
  final Article article;

  const DetailsNews({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      appBar: const CustomAppBar(title: 'Details News'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: article.urlToImage != null
                  ? Image.network(
                      article.urlToImage!,
                      height: 248,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        height: 248,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.broken_image, size: 48),
                      ),
                    )
                  : Container(
                      height: 248,
                      width: double.infinity,
                      color: Colors.grey.shade300,
                    ),
            ),
            const SizedBox(height: 16),
            Text(
              article.content ?? '',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xffE4E6EB),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              article.author ?? '',
              style: TextStyle(fontSize: 14, color: Color(0xffB0B3B8)),
            ),
            const SizedBox(height: 12),
            Text(
              article.description ?? '',
              style: const TextStyle(
                fontSize: 26,
                height: 1.5,
                color: Color(0xffDADBDD),
                fontWeight: .w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
