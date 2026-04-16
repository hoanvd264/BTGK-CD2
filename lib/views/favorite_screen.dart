import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/article_provider.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ArticleProvider>(context);

    if (provider.favorites.isEmpty) {
      return Center(
        child: Text("Chưa có bài yêu thích"),
      );
    }

    return ListView.builder(
      itemCount: provider.favorites.length,
      itemBuilder: (context, index) {
        final article = provider.favorites[index];

        return ListTile(
          leading: Image.network(article.imageUrl,
              width: 60, fit: BoxFit.cover),
          title: Text(article.title),
          subtitle: Text(article.date),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    DetailScreen(article: article),
              ),
            );
          },
        );
      },
    );
  }
}