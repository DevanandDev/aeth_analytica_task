import 'package:flutter/material.dart';
import 'package:productlist/provider/auth_provider.dart';
import 'package:productlist/provider/product_provider.dart';
import 'package:productlist/screens/product_screen.dart';
import 'package:provider/provider.dart';

class MyLoginPage extends StatelessWidget {
   MyLoginPage({super.key});

final TextEditingController usernameController = TextEditingController();
final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final auth=Provider.of<AuthProvider>(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Text('Login Screen'),
              
            ),
            TextFormField(
              controller: usernameController,
              decoration: InputDecoration(
                labelText: 'Username',)
            ),const SizedBox(height: 10,),
            TextFormField(
              controller: passwordController,
              decoration: InputDecoration(
                labelText: 'Password',)
            ),const SizedBox(height: 20,),
            auth.isLogin ? CircularProgressIndicator() :
            ElevatedButton(
              onPressed: ()async {
                await auth.login(usernameController.text, passwordController.text);
               
               
               ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Login Successful')),
               );
               Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProductListScreen()));
              },
              child: Text('Login'),
            ),
          ],
        ),
      ),
      
    );
  }
}