import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sample_firebase/Service/image_upload_services.dart';

class ImageUploadViewModel extends ChangeNotifier{
    var uploadService = ImageUploadService();

    bool isLoading = false;
    String? imageUrl;

    Future<void> pickAndUploadImage() async{
      isLoading = true;

      notifyListeners();
    imageUrl = await uploadService.pickAndUploadImage();
    isLoading=false;
    notifyListeners();
    }
}