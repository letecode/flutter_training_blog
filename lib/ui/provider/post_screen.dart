import 'package:blog/models/post.dart';
import 'package:blog/providers/post_provider.dart';
import 'package:blog/services/post_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProviderPostScreen extends ConsumerStatefulWidget {
  final int id;
  const ProviderPostScreen(this.id, {super.key});

  @override
  ConsumerState<ProviderPostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends ConsumerState<ProviderPostScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    final postAsync = ref.watch(singlePostProvider(widget.id));

    return Scaffold(
      appBar: AppBar(title: Text("Details"),),
      body: postAsync.when(
        data: (post) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 8,
              children: [
                Text(post.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),),
                Text(post.body),
              ],
            ),
          );
        },
        error: (e, _) => Center(child: Text(e.toString()),),
        loading: () => const Center(child: CircularProgressIndicator(),),
      ),
    );
  }
}
