import 'package:aeth_analytica_mt/providers/auth_provider.dart';
import 'package:aeth_analytica_mt/screens/product_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController userController = TextEditingController(text: 'emilys');
  final TextEditingController passwordController = TextEditingController(text: 'emilyspass');
  bool obscurePassword = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Consumer<AuthProvider>(
          builder: (context, auth, child) {
            return Form(
            key: _formKey,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Text('Login', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                  SizedBox(height: 20,),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder()
                    ),
                    
                    controller: userController,
                    validator: (value) {
                      if(value == null || value.isEmpty){
                        return 'Please enter email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10,),
                  TextFormField(
                    controller: passwordController,
                    obscureText: obscurePassword,
                    
                    decoration: InputDecoration(
                      labelText: 'Password',
                      suffixIcon: IconButton(
                        icon: Icon(
                          obscurePassword ? Icons.visibility_off : Icons.visibility
                        ),
                        onPressed: (){
                          setState(() {
                            obscurePassword = !obscurePassword;
                          });
                        },
                      ),
                      border: OutlineInputBorder()
                    ),
                    validator: (value) {
                      if(value == null || value.isEmpty){
                        return 'Please enter password';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20,),
                  ElevatedButton(
                  onPressed: auth.isLoading
                      ? null
                      : () async {
                          await auth.login(
                            userController.text,
                            passwordController.text,
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductListScreen(),
                            ),
                          );
                        },
                  child: auth.isLoading
                      ? CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text("Login"),
                ),
                ],
              ),
            ),
          );
          },
        )
      ),
    );
  }
}