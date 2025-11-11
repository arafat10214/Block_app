import 'package:get_storage/get_storage.dart';

class AuthStorage {
  

  final box = GetStorage();


  Future<void> savetoken(String token) async => await box.write('Token' , token);
  String? getToken() => box.read('token');
  Future<void> clearToken()async => await box.remove("token");
}