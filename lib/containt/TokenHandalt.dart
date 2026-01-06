


import 'package:shared_preferences/shared_preferences.dart';

void _saveToken(String token) async {
  SharedPreferences prefs=await SharedPreferences.getInstance();
  await prefs.setString('token', token);

}

 _getToken() async {
  SharedPreferences prefs=await SharedPreferences.getInstance();
  return prefs.getString('token');
}