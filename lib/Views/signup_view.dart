import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sample_firebase/View_models/auth_controller.dart';
import 'package:sample_firebase/Views/login_view.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = AuthController();
    final TextEditingController nameController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    return  Scaffold(
      body: Padding(padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        
        children: [
         TextFormField(
            decoration: InputDecoration(labelText: "Name"),
            controller: nameController,
            ),
            TextFormField(
            decoration: InputDecoration(labelText: "Email"),
            controller: emailController,
            ),
            TextFormField(
            decoration: InputDecoration(labelText: "Phone"),
            controller: phoneController,
            ),
            TextFormField(
            decoration: InputDecoration(labelText: "Password"),
            controller: passwordController,
            ),
            ElevatedButton(onPressed: provider.isLoading? null 
          : () async{
            try{
              await provider.signUp(
                nameController.text.trim(),
                emailController.text.trim(),
                phoneController.text.trim(),
                passwordController.text.trim());
              if(provider.user != null){
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>LoginView()), (route)=>false
                );
              }
            }catch(e){
              ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text(e.toString())));
            }
          }, child: provider.isLoading? Center(child: CircularProgressIndicator(),):
          Text("Sign up"),),

        ],

      ),
      ),
    );
  }
}