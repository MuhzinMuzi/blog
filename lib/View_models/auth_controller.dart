import 'package:flutter/material.dart';
import 'package:sample_firebase/Models/auth_model.dart';
import 'package:sample_firebase/Service/auth_services.dart';
import 'package:sample_firebase/View_models/error_handler.dart';

class AuthController extends ChangeNotifier{

var authService = AuthServices();

UserModel? user;
bool isLoading=false;
AuthController(){
  getCurrentUserData();
}


//fetchData
Future<void>getCurrentUserData()async{
  try{
    String? u =await authService.getCurrentUserId();
    if(u != null){
      await authService.fetchUserData(u);
    }
  }catch(e){
    debugPrint(e.toString());
  }finally{
    isLoading=false;
    notifyListeners();
  }
}

Future<void>signUp(
  String name,
  String email,
  String phone,
  String password,
)async{
  isLoading = true;
  notifyListeners();

  try {
    user = await authService.signUp(name, email, phone, password);
  }catch(e){
    debugPrint(e.toString());
  }finally{
    isLoading = false;
    notifyListeners();
  }
}

Future<void>login(String email,String password)async{
  isLoading = true;
  notifyListeners();
  try{
    String? uid =  await authService.logIn(email,password);
    if(uid !=null){
      user = await authService.fetchUserData(uid);
    }
  }catch (e){
    debugPrint(e.toString());
  }finally{
    isLoading = false;
    notifyListeners();

  }
}

Future<void>logOut()async{
  isLoading = true;
  notifyListeners();
  try{
    await authService.logOut();
    user = null;
  }catch(e){
    debugPrint(e.toString());
  }finally{
    isLoading = false;
    notifyListeners();
  }
}


}