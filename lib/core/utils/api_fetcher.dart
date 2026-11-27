import 'package:flutter/material.dart';
import 'package:shop_mall_afrik/index.dart';

class ApiFetcher {
  ApiFetcher._();

  static final ApiFetcher _instance = ApiFetcher._();
  static ApiFetcher get instance => _instance;

  Future<dynamic> register({
    required String username,
    required String password,
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required String dob
  }) async {
    try {
      var response = await ApiServices.register(
        // username: username,
        password: password,
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
        dob: dob
      );

      debugPrint("Func register::: ");
      debugPrint("$response");
      if (response is Map && response['Success'] == true) {
        debugPrint("Registration successful, updating auth data");
        systemBloc.updateAuthData(response['Result']);
        await userDetails();
      }

      return response;
    } catch (e) {
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> login({
    required String email,
    required String password,
  }) async {
    try {
      var response = await ApiServices.login(
        email: email,
        password: password,
      );

      debugPrint("Func login::: ");
      debugPrint("$response");
      if (response is Map && response['Success'] == true) {
        debugPrint("Login successful, updating auth data");
        systemBloc.updateAuthData(response['Result']);
        await userDetails();
      }

      return response;
    } catch (e) {
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> refreshAccessToken({
    required String refreshToken,
  }) async {
    try {
      var response = await ApiServices.refreshAccessToken(
        refreshToken: refreshToken,
      );

      debugPrint("Func refresh access token::: ");
      debugPrint("$response");
      if (response is Map && response['Success'] == true) {
        debugPrint("Refresh successful, updating auth data");
        systemBloc.updateAuthData(response['Result']);
        await userDetails();
      }

      return response;
    } catch (e) {
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> userDetails() async {
    try {
      var response = await ApiServices.userDetails();

      debugPrint("Func user details::: ");
      debugPrint("$response");
      if (response is Map && response['Success'] == true) {
        debugPrint("User details successful, updating user data");
        systemBloc.updateUser(response['Result']);
      }

      return response;
    } catch (e) {
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  //
  Future<dynamic> getCategories() async {
    try {
      var response = await ApiServices.getCategories();

      debugPrint("Func get categories::: ");
      debugPrint("$response");
      if(response is Map && response['Success'] == true){
        debugPrint("About to go update categories");
        itemBloc.updateCategories(response["Result"]);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> getFeatures() async {
    try {
      var response = await ApiServices.getFeatures();

      debugPrint("Func get features::: ");
      debugPrint("$response");
      if(response is Map && response['Success'] == true){
        debugPrint("About to go update features");
        itemBloc.updateFeatures(response["Result"]);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> getPurposes() async {
    try {
      var response = await ApiServices.getPurposes();

      debugPrint("Func get purposes::: ");
      debugPrint("$response");
      if(response is Map && response['Success'] == true){
        debugPrint("About to go update purposes");
        itemBloc.updatePurposes(response["Result"]);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> getItems() async {
    try {
      var response = await ApiServices.getItems();

      debugPrint("Func get items::: ");
      debugPrint("$response");
      if(response is Map && response['Success'] == true){
        debugPrint("About to go update items");
        itemBloc.updateItems(response["Result"]);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> getOrders() async {
    try {
      var response = await ApiServices.getOrders();

      debugPrint("Func get orders::: ");
      debugPrint("$response");
      if(response is Map && response['Success'] == true){
        debugPrint("About to go update orders");
        // systemBloc.updateCategories(response["result"]);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> getOrder({ required String orderId }) async {
    try {
      var response = await ApiServices.getOrder(orderId: orderId);

      debugPrint("Func get order::: ");
      debugPrint("$response");
      if(response is Map && response['Success'] == true){
        debugPrint("About to go update order");
        // systemBloc.updateOrder(response["result"]);
      }

      return response;
    } catch(e){
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }

  Future<dynamic> postCurrency({
    required String currencyName,
    required String currencyCode,
    required String currencySymbol,
  }) async {
    try {
      var response = await ApiServices.addCurrency(
        currencyName: currencyName,
        currencyCode: currencyCode,
        currencySymbol: currencySymbol,
      );

      debugPrint("Func add currency::: ");
      debugPrint("$response");
      if (response is Map && (response['Success'] == true)) {
        debugPrint("About to refresh currencies");
        // await getCurrencies();
      }

      return response;
    } catch (e) {
      debugPrint("An error occurred in the api fetcher: $e");
      return null;
    }
  }
}