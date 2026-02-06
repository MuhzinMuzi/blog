import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class ImageUploadService{
  static const String cloudName= "duybmwu5z";
  static const String uploadPreset = "samplePreset";

final ImagePicker pick = ImagePicker();
Future<File?> pickImage()async{
  final XFile? pickedImageFile = await pick.pickImage(
    source: ImageSource.gallery);

    if(pickedImageFile == null)return null;
    return File(pickedImageFile.path);
}
//upload image to cloudinary
Future<String?> uploadImage(File imageFile)async{
  final url = Uri.parse("https://api.cloudinary.com/v1_1/$cloudName/upload");

  final request = http.MultipartRequest("POST", url)
  ..fields['upload_preset']=uploadPreset
  ..files.add(await http.MultipartFile.fromPath("file",imageFile.path));
  final response = await request.send();
  if(response.statusCode == 200){
    final data = json.decode(await response.stream.bytesToString());
    return data['secure_url'];
  }
  return null;

}

Future<String?> pickAndUploadImage()async{
  final File? imageFile = await pickImage();
  if(imageFile == null) return null;
  return await uploadImage(imageFile);
}

}