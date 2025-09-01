import 'package:blog/providers/post_provider.dart';
import 'package:blog/ui/create_screen.dart';
import 'package:blog/ui/provider/post_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProviderHomeScreen extends ConsumerWidget {
  const ProviderHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final postAsync = ref.watch(postProvider);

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
      body: postAsync.when(
        data: (posts) {
          return RefreshIndicator(
            onRefresh: () async {
              ref.read(postProvider.notifier).fetchPosts();
            },
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(posts[index].title),
                  subtitle: Text("ID: ${posts[index].id}"),
                  onTap: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => ProviderPostScreen(posts[index].id)
                      ));
                  },
                );
              }
            ),
          );
        },
        error: (e, _) =>  Center(child: Text(e.toString())),
        loading: () => Center(child: CircularProgressIndicator(),)
      ),
    );
  }
}
