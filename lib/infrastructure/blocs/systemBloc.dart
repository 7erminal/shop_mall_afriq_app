import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

class SystemBloc with ChangeNotifier {
  // List<Configurations> configurations = [];
  // Configurations configuration = Configurations();


  String token = '';

  String errorMessage = '';
  UserModel user = UserModel();

  // In-memory auth state.
  String accessToken = '';
  String refreshToken = '';
  String tokenType = '';
  String userType = '';
  int expiresIn = 0;
  DateTime? tokenExpiry;

  bool get isLoggedIn => accessToken.isNotEmpty;

  bool get isTokenExpired {
    if (!isLoggedIn || tokenExpiry == null) return true;
    return DateTime.now().isAfter(tokenExpiry!);
  }

  void updateUser(dynamic newUser) {
    try{
      debugPrint("Updating user with data: $newUser");
      user = UserModel.fromJson(newUser);
      debugPrint("User updated successfully: ${user.toJson()}");
    } catch (e) {
      debugPrint("Error printing newUser: $e");
    }
    debugPrint("User updated: Notifying listeners");
    notifyListeners();
  }

  void updateToken(String newToken) {
    token = newToken;
    notifyListeners();
  }

  /// Stores the parsed login/register token payload
  /// ({ UserType, Token: { AccessToken, RefreshToken, TokenType, ExipresIn } })
  /// in memory and computes when it expires.
  void updateAuthData(dynamic tokenData) {
    try {
      debugPrint("Updating auth data with: $tokenData");
      final model = TokenModel.fromJson(tokenData);
      accessToken = model.accessToken;
      refreshToken = model.refreshToken;
      tokenType = model.tokenType;
      userType = model.userType;
      expiresIn = model.expiresIn;
      tokenExpiry = expiresIn > 0
          ? DateTime.now().add(Duration(seconds: expiresIn))
          : DateTime.now();
      debugPrint("Auth data updated. accessToken: ${accessToken.isNotEmpty}");
    } catch (e) {
      debugPrint("Error parsing auth data: $e");
    }
    notifyListeners();
  }

  void updateErrorMessage(String newErrorMessage) {
    errorMessage = newErrorMessage;
    notifyListeners();
  }

  void clearData() {
    token = '';
    errorMessage = '';
    user = UserModel();
    accessToken = '';
    refreshToken = '';
    tokenType = '';
    userType = '';
    expiresIn = 0;
    tokenExpiry = null;
    notifyListeners();
  }

}