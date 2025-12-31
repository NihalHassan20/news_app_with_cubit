import 'package:flutter/foundation.dart';

class NewsModel {
  NewsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.source,
    required this.publishedAt,
    required this.author,
    required this.content
  });

  final String author;
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String source;
  final DateTime publishedAt;
  final String content;

  factory NewsModel.fromJson(Map<String,dynamic> json){

    return NewsModel(
      id: json['source']?['id'] ?? "No ID",
      title: json['title'] ?? "No Title",
      description: json['description'] ?? "No Description",
      imageUrl: json['urlToImage'] ?? "https://via.placeholder.com/150", 
      source: json['source']?['name'] ?? "Unknown source", 
      publishedAt: DateTime.parse(json['publishedAt'] ?? "2024-01-01T00:00:00Z"), 
      author: json['author'] ?? "Unknown Author",
      content: json['content'] ?? "No Content");
  }
}
