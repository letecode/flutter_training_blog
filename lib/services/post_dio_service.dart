import 'package:blog/services/dio_client.dart';

import '../models/post.dart';

class PostDioService {
  final DioClient api;
  PostDioService(this.api);

  Future<List<Post>> fetchPosts() async {
      final res = await api.dio.get('/posts');

      if(res.statusCode == 200) {
        final List data = res.data;
        return data.map((e) => Post.fromJson(e)).toList();
      }

      throw Exception("erreur : ${res.statusCode} ");
  }

  Future<Post> fetchById(int id) async {
    final res = await api.dio.get('/posts/$id');

    if(res.statusCode == 200) {
      return Post.fromJson(res.data);
    }

    throw Exception("erreur : ${res.statusCode} ");
  }

  Future<Post> createPost({required String title, required String body}) async {

    final res = await api.dio.post(
      "/posts",
      data: {
        "title": title,
        "body": body,
        "userId": 1,
      });

    if(res.statusCode == 201) {
      return Post.fromJson(res.data);
    }

    throw Exception("erreur : ${res.statusCode} ");
  }
}