import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/article.dart';
import 'package:news_app/models/category.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/category_card.dart';
import 'package:news_app/widgets/category_list_tile.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Category> categories = [
    Category(
      name: 'Business',
      image:
          'https://t3.ftcdn.net/jpg/04/40/29/94/360_F_440299419_s4b12RfNDJvpplheVDmKdhFGJiHlAYNs.jpg',
    ),
    Category(
      name: 'Entertainment',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSy1_-CtaHKfJ4P5lrBXGx0OmVKg5EwqQKovg&s',
    ),
    Category(
      name: 'General',
      image:
          'https://media.gettyimages.com/id/1697748501/photo/retiring-chairman-of-the-joints-chiefs-army-general-mark-milley-reviews-the-troops-during-the.jpg?s=612x612&w=gi&k=20&c=lEHMB3vKjst71VVd1j9-LwUdbsYkZkAUmrSI7MJONRs=',
    ),
    Category(
      name: 'Health',
      image:
          'https://t3.ftcdn.net/jpg/01/38/58/36/360_F_138583672_qcRVXRtLhbzXii7icj3F7mCBlrgYFhaw.jpg',
    ),
    Category(
      name: 'Science',
      image:
          'https://media.newyorker.com/photos/59095256019dfc3494e9de53/master/pass/gary-marcus-science.jpg',
    ),
    Category(
      name: 'Sports',
      image:
          'https://www.progressivesoccertraining.com/wp-content/uploads/2024/05/is-soccer-the-most-popular-sport-in-the-world.webp',
    ),
    Category(
      name: 'Technology',
      image:
          'https://globalfocusmagazine.com/wp-content/uploads/2020/02/Engaging_with_technology-1536x1024.jpg',
    ),
  ];
  List<ArticleModel> articles = [];

  bool isLoading = true;
  String currentCategory = 'general';
  @override
  void initState() {
    super.initState();
    getNews();
  }

  void getNews() async {
    isLoading = true;
    setState(() {});
    try {
      articles = await NewsService(Dio()).getGeneralNews(currentCategory);
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading = false;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'News',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'App',
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 80,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    currentCategory = categories[index].name.toLowerCase();
                    getNews();
                  },
                  child: CategoryCard(category: categories[index]),
                );
              },
            ),
          ),
          Expanded(
            child:
                isLoading
                    ? Center(child: CircularProgressIndicator())
                    : ListView.builder(
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        return CategoryListTile(article: articles[index]);
                      },
                    ),
          ),
        ],
      ),
    );
  }
}
