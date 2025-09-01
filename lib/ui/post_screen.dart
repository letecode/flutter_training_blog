import 'package:blog/models/post.dart';
import 'package:blog/services/post_service.dart';
import 'package:flutter/material.dart';

class PostScreen extends StatefulWidget {

  final int id;
  const PostScreen(this.id, {super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final service = PostService();
  late Future<Post> future;

  @override
  void initState() {
    super.initState();
    future = service.fetchById(widget.id);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: future,
      builder: (context, snap) {

        if(snap.connectionState == ConnectionState.waiting) {
          return  const Center(child: CircularProgressIndicator(),);
        }

        if(snap.hasError) {
          return Center(child: Text(snap.error.toString()),);
        }

        final post = snap.data!;

        return Scaffold(
          appBar: AppBar(title: Text(post.title),),
          body: Text(post.body),
        );
      }
    );
  }
}
