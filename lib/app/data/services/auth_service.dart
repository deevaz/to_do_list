import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService extends GetxService {
  late SharedPreferences _prefs;
  final _isLoggedIn = false.obs;
  final _username = 'User'.obs;

  bool get isLoggedIn => _isLoggedIn.value;
  String get username => _username.value;

  Future<AuthService> init() async {
    _prefs = await SharedPreferences.getInstance();
    _isLoggedIn.value = _prefs.getBool('isLoggedIn') ?? false;
    _username.value = _prefs.getString('username') ?? 'User';
    return this;
  }

  Future<void> saveSession(bool status, String username) async {
    await _prefs.setBool('isLoggedIn', status);
    await _prefs.setString('username', username);
    _isLoggedIn.value = status;
    _username.value = username;
  }

  Future<void> logout() async {
    await _prefs.clear();
    _isLoggedIn.value = false;
    _username.value = 'User';
    Get.offAllNamed('/login');
  }
}
