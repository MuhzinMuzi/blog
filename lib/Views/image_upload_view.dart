import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sample_firebase/View_models/image_upload_view_model.dart';

class ImageUploadView extends StatelessWidget {
  const ImageUploadView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ImageUploadViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: Text("Upload Image"),),
      body: Center(
        child: Column(
          children: [
            if(provider.isLoading)const CircularProgressIndicator(),

            if(provider.imageUrl != null)...[
              Image.network(provider.imageUrl!,height:200),
              const Text("Uploaded Successfully"),
            ],
            ElevatedButton(onPressed: provider.isLoading? null:(){
              context.read<ImageUploadViewModel>().pickAndUploadImage();
            }, child: Text("Pick And Upload"))
          ],
        ),
      ),
    );
  }
}