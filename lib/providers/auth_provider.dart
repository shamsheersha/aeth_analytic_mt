import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  String? token;

  Future login(String email, String password) async {
    isLoading = true;
    notifyListeners();

    final response = await http.post(
      Uri.parse('https://dummyjson.com/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      token = data['token'];
      // final prefs = await SharedPreferences.getInstance();
      // await prefs.setString('token', token!);
      isLoading = false;
      notifyListeners();
      return true;
    } else {
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Future<void> loadToken() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   token = prefs.getString('token');
  //   notifyListeners();
  // }

  bool get isLoggedIn => token != null;
}
