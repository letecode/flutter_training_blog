import 'dart:async';

import 'package:blog/models/post.dart';
import 'package:blog/services/dio_client.dart';
import 'package:blog/services/post_dio_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider((_) => DioClient());
final apiServiceProvider = Provider((ref) => PostDioService(ref.read(dioProvider)));

final singlePostProvider = FutureProvider.family<Post, int>((ref, id) async {
  return ref.read(apiServiceProvider).fetchById(id);
});

final postsProvider = FutureProvider<List<Post>>((ref) async {
  return ref.read(apiServiceProvider).fetchPosts();
});

class PostNotifier extends AsyncNotifier<List<Post>> {
  @override
  Future<List<Post>> build() {
    return fetchPosts();
  }

  Future<List<Post>> fetchPosts() async {
    try {
      final api = ref.read(apiServiceProvider);
      final res = await api.fetchPosts();
      return res;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<Post> fetchById(int id) async {
    try {
      final api = ref.read(apiServiceProvider);
      final res = await api.fetchById(id);
      return res;
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}

final postProvider = AsyncNotifierProvider<PostNotifier, List<Post>>(PostNotifier.new);


