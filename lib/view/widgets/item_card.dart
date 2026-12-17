import 'package:flutter/material.dart';
import 'package:news_app/data/models/news_model.dart';

class ItemCard extends StatelessWidget {
  final Article article;
  final VoidCallback? onTap;

  const ItemCard({super.key, required this.article, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Color(0xff202020),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                article.urlToImage ?? 'https://via.placeholder.com/300x200',
                fit: BoxFit.cover,
                width: double.infinity,
                height: 183,

                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (_, _, _) => const Center(
                  child: Icon(Icons.broken_image_outlined, size: 20),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // الكاتيجوري
            Text(
              article.author ?? 'unkown',
              style: TextStyle(
                fontSize: 13,
                fontWeight: .w500,
                color: Color(0xffB0B3B8),
              ),
            ),
            const SizedBox(height: 4),

            // العنوان
            Text(
              article.title ?? 'unkown',
              style: TextStyle(
                fontSize: 16,
                fontWeight: .w500,
                color: Color(0xffE4E6EB),
              ),
            ),

            // الوصف
          ],
        ),
      ),
    );
  }
}
