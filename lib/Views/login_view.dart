import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sample_firebase/View_models/auth_controller.dart';
import 'package:sample_firebase/blog/home_page.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final provider=AuthController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    return  Scaffold(
      body: Padding(padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextFormField(
            decoration: InputDecoration(labelText: "Email"),
            controller: emailController,
            
          ),

          TextFormField(
            decoration: InputDecoration(labelText: "Password"),
            controller: passwordController,
          ),

          ElevatedButton(onPressed: provider.isLoading? null 
          : () async{
            try{
              await provider.login(
                emailController.text.trim(),
                passwordController.text.trim());
              if(provider.user != null){
                Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>HomeView()), (route)=>false
                );
              }
            }catch(e){
              ScaffoldMessenger.of(context,).showSnackBar(SnackBar(content: Text(e.toString())));
            }
          }, child: provider.isLoading? Center(child: CircularProgressIndicator(),):
          Text("LogIn"),),
        ],
      ),
      ) 
    );
  }
}