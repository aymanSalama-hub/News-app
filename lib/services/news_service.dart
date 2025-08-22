import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:news_app/models/article.dart';

class NewsService {
  final Dio dio;

  NewsService(this.dio);

  Future<List<ArticleModel>> getGeneralNews(String category) async {
    try {
      var response = await dio.get(
        'https://newsapi.org/v2/everything?q=$category&sortBy=popularity&apiKey=2e59d1bd543e4cdbb4a8cd6f362281fd',
      );

      Map<String, dynamic> jsonData = response.data;

      List<dynamic> articles = jsonData["articles"];

      List<ArticleModel> articlesList = [];

      for (var article in articles) {
        ArticleModel articleModel = ArticleModel(
          image: article["urlToImage"],
          title: article["title"],
          subTitle: article["description"],
        );
        articlesList.add(articleModel);
      }

      return articlesList;
    } on Exception catch (e) {
      log(e.toString());
      return [];
    }
  }
}
