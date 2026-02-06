import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sample_firebase/Models/auth_model.dart';
import 'package:sample_firebase/View_models/error_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore db = FirebaseFirestore.instance;

  //signup
  Future<UserModel?> signUp(
    String name,
    String email,
    String phone,
    String password,
  ) async {
    try {
      var userCred = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? appUser = userCred.user;
      if (appUser != null) {
        UserModel newUser = UserModel(
          uid: appUser.uid,
          name: name,
          email: email,
          phone: phone,
        );
        await db.collection("users").doc(appUser.uid).set(newUser.toJson());

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("userid", appUser.uid);
        return newUser;
      }
      return null;
    } catch (e) {
      throw ErrorHandler.handleFirebaseAuthError(e.toString());
    }
  }

  //login
  Future<String?> logIn(String email, String password) async {
    try {
      var userCred = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      User? appUser = userCred.user;

      if (appUser != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("userId", appUser.uid);
        return appUser.uid;
      }
      return null;
    } catch (e) {
      throw ErrorHandler.handleFirebaseAuthError(e.toString());
    }
  }

  //logout

  Future<void> logOut() async {
    try {
      await auth.signOut();
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove("userId");
    } catch (e) {
      throw ErrorHandler.handleFirebaseAuthError(e.toString());
    }
  }

  //  get Uerid of current user
  Future<String?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("userId");
  }


  //fetch user from firestore

  Future<UserModel?>fetchUserData(String uid)async{
    try{
      var userDoc = await db.collection("users").doc(uid).get();

      if(userDoc.exists){
        return UserModel.fromJson(userDoc.data()as Map<String,dynamic>);
      }
      return null;
    }catch (e){
      throw ErrorHandler.handleFirebaseAuthError(e.toString());
    }
  }
}
