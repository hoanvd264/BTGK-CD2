import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/article.dart';
import '../viewmodels/article_provider.dart';

class DetailScreen extends StatelessWidget {
  final Article article;

  DetailScreen({required this.article});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ArticleProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Chi tiết"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼 IMAGE (🔥 FIX HANDSHAKE + NULL)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                article.imageUrl.isNotEmpty
                    ? article.imageUrl
                    : "https://picsum.photos/400",
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,

                // ✅ FIX lỗi ảnh
                errorBuilder: (context, error, stackTrace) {
                  return Image.network(
                    "https://picsum.photos/400",
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 📝 TITLE
                  Text(
                    article.title,
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  // 📅 DATE
                  Text(
                    article.date,
                    style: TextStyle(color: Colors.grey),
                  ),

                  SizedBox(height: 15),

                  // 📄 CONTENT
                  Text(
                    article.body.isNotEmpty
                        ? article.body
                        : "Không có nội dung",
                    style: TextStyle(fontSize: 16),
                  ),

                  SizedBox(height: 20),

                  // ❤️ BUTTON (UPDATE REALTIME)
                  Center(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red),
                      onPressed: () {
                        provider.toggleFavorite(article);
                      },
                      icon: Icon(
                        provider.isFavorite(article)
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                      label: Text(
                        provider.isFavorite(article)
                            ? "Bỏ yêu thích"
                            : "Yêu thích",
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}