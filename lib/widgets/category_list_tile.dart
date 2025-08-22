import 'package:flutter/material.dart';
import 'package:news_app/models/article.dart';

class CategoryListTile extends StatelessWidget {
  const CategoryListTile({super.key, required this.article});
  final ArticleModel article;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.network(article.image),
          ),
          SizedBox(height: 10.0),
          Text(
            article.title,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 10.0),
          Text(
            article.subTitle,
            style: TextStyle(color: Colors.grey),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Divider(thickness: 1),
        ],
      ),
    );
  }
}
