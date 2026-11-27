import 'package:shop_mall_afrik/index.dart';

class AuthService {
  Future<bool> signUp({
    required String username,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String email,
    required String password,
    required String dob
  }) async {
    final response = await ApiFetcher.instance.register(
      username: username,
      firstName: firstName,
      lastName: lastName,
      phoneNumber: phoneNumber,
      email: email,
      password: password,
      dob: dob
    );

    final ok = response is Map && response['Success'] == true;
    if (!ok) {
      systemBloc.updateErrorMessage(_message(response, fallback: 'Registration failed'));
      return false;
    }
    return true;
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final response = await ApiFetcher.instance.login(
      email: email,
      password: password,
    );

    final ok = response is Map && response['Success'] == true;
    if (!ok) {
      systemBloc.updateErrorMessage(_message(response, fallback: 'Login failed'));
      return false;
    }
    return true;
  }

  /// Refreshes the access token using the stored refresh token.
  Future<bool> refreshAccessToken() async {
    final refresh = systemBloc.refreshToken;
    if (refresh.isEmpty) return false;

    final response = await ApiFetcher.instance.refreshAccessToken(
      refreshToken: refresh
    );

    final ok = response is Map && response['Success'] == true;
    if (!ok) {
      systemBloc.updateErrorMessage(_message(response, fallback: 'Session expired'));
      return false;
    }
    return true;
  }

  void logout() {
    systemBloc.clearData();
  }

  bool get isLoggedIn => systemBloc.isLoggedIn;

  String _message(dynamic response, {required String fallback}) {
    if (response is Map) {
      final statusDesc = response['StatusDesc'];
      if (statusDesc is String && statusDesc.isNotEmpty) return statusDesc;
    }
    return fallback;
  }
}