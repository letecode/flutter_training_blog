import 'package:blog/services/post_service.dart';
import 'package:flutter/material.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  final service = PostService();
  TextEditingController titleController = TextEditingController();
  TextEditingController bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create"),),
      body: Form(
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                  hintText: "Entrer le titre"
                ),
              ),
              TextFormField(
                controller: bodyController,
                keyboardType: TextInputType.multiline,
                maxLines: 5,
                decoration: InputDecoration(
                    hintText: " Entrer le body"
                ),
              ),

              ElevatedButton(
                  onPressed: () async {
                    if(titleController.text.isNotEmpty && bodyController.text.isNotEmpty) {
                      final post = await service.createPost(
                          title: titleController.text.trim(),
                          body: bodyController.text.trim()
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Crée : ${post.id}"))
                      );
                    }
                  },
                  child: Text("Publier le post")
              )
            ],
          )
      ),
    );
  }
}
