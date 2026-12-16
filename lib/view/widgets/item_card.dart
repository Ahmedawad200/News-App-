import 'package:flutter/material.dart';

class ItemCard extends StatelessWidget {
  final String imageUrl;
  final String category;
  final String title;
  final VoidCallback? onTap;

  const ItemCard({
    super.key,
    required this.imageUrl,
    required this.category,
    required this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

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
                imageUrl,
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
            Text(category, style: text.bodySmall),
            const SizedBox(height: 4),

            // العنوان
            Text(title, style: text.bodyMedium),

            // الوصف
          ],
        ),
      ),
    );
  }
}
