import 'package:blog/services/post_service.dart';
import 'package:blog/ui/create_screen.dart';
import 'package:blog/ui/post_screen.dart';
import 'package:flutter/material.dart';

import '../models/post.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final service = PostService();
  late Future<List<Post>> future;

  @override
  void initState() {
    super.initState();
    future = service.fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mon Blog"),
        actions: [
          IconButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => CreateScreen()));
              },
              icon: Icon(Icons.edit_note_rounded)
          )
        ],
      ),
      body: FutureBuilder(
        future: future,
        builder: (context, snap) {
          
          if(snap.connectionState == ConnectionState.waiting) {
            return  const Center(child: CircularProgressIndicator(),);
          }
          
          if(snap.hasError) {
            return Center(child: Text(snap.error.toString()),);
          }
          
          final posts = snap.data!;
          
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(posts[index].title),
                subtitle: Text("ID: ${posts[index].id}"),
                onTap: () {
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => PostScreen(posts[index].id)
                    ));
                },
              );
            }
          );
        }
      ),
    );
  }
}
