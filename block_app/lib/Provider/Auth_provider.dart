import 'package:block_app/Api_%20Service/Api_service.dart';
import 'package:block_app/Api_%20Service/Urls.dart';
import 'package:block_app/Auth_storage/Auth_storage.dart';
import 'package:flutter/material.dart';


class AuthProvider extends ChangeNotifier {
  bool isLoading = false;
  final AuthStorage _storage = AuthStorage();
  


  Future<Map<String, dynamic>> register({
  required String name,
  required String email,
  required String password,
  required String phone,
}) async {
  isLoading = true;
  notifyListeners();

  final response = await ApiService.postData(Urls.register, {
    "name": name,
    "email": email,
    "password": password,
    "phone": phone,
  });

  isLoading = false;
  notifyListeners();

  final data = response['body'];
  print("Register Response: $data");

  if ((response['statusCode'] == 200 || response['statusCode'] == 201) &&
      data['success'] == true) {
    final token = data['data']['token'];
    await _storage.savetoken(token);
    return {"success": true, "message": data['message'] ?? "Registration successful"};
  } else {
    return {"success": false, "message": data['message'] ?? "Registration failed"};
  }
}


  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    isLoading = true;
    notifyListeners();

    final response = await ApiService.postData(Urls.login, {
      "email": email,
      "password": password,
    });

    isLoading = false;
    notifyListeners();

    final data = response['body'];
    print("Login Response: $data");
    
     if ((response['statusCode'] == 200 || response['statusCode'] == 201) &&
      data['success'] == true) {
      final token = data['data']['token'];
      await _storage.savetoken(token);
      return {"success": true, "message": data['message'] ?? "Login successful"};
    } else {
      return {"success": false, "message": data['message'] ?? "Invalid credentials"};
    }
  }

  String? get token => _storage.getToken();

  Future<void> Storage() async {
  await _storage.clearToken();
}

}
