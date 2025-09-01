import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';

class PostService {
  final _baseUrl = "https://jsonplaceholder.typicode.com";

  Future<List<Post>> fetchPosts() async {
      final uri = Uri.parse('$_baseUrl/posts');
      final res = await http.get(uri).timeout(const Duration(seconds: 10));

      if(res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        return data.map((e) => Post.fromJson(e)).toList();
      }

      throw Exception("erreur : ${res.statusCode} ");
  }

  // token
  Future<Post> fetchById(int id) async {
    final uri = Uri.parse('$_baseUrl/posts/$id');
    final res = await http.get(uri).timeout(const Duration(seconds: 10));

    if(res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return Post.fromJson(data);
    }

    throw Exception("erreur : ${res.statusCode} ");
  }

  Future<Post> createPost({required String title, required String body}) async {
    final uri = Uri.parse('$_baseUrl/posts');
    final token = 'Hello';

    final res = await http.post(
        uri,
      body: jsonEncode({
        "title": title,
        "body": body,
        "userId": 1,
      }),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token'
      }
      ).timeout(const Duration(seconds: 10));

    if(res.statusCode == 201) {
      final data = jsonDecode(res.body);
      return Post.fromJson(data);
    }

    throw Exception("erreur : ${res.statusCode} ");
  }
}