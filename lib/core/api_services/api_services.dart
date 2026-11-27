import 'package:shop_mall_afrik/index.dart';
import 'package:flutter/material.dart';

class ApiServices {

  static Future<dynamic> register({
    required String firstName,
    required String lastName,
    // required String username,
    required String email,
    required String phoneNumber,
    required String password,
    required String dob,
  }) async {
    try {
      var body = {
        'FirstName': firstName,
        'LastName': lastName,
        // 'Username': username,
        'Email': email,
        'PhoneNumber': phoneNumber,
        'Password': password,
        'Dob': dob,
      };
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.register,
        body: body,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("REGISTER RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> login({
    required String email,
    required String password,
  }) async {
    try {
      var body = {
        'Email': email,
        'Password': password,
      };
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.login,
        body: body,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("LOGIN RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> refreshAccessToken({
    required String refreshToken,
  }) async {
    try {
      var body = {
        'Value': refreshToken,
      };
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.refreshToken,
        body: body,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("LOGIN RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> userDetails() async {
    try {
      var header = {
        'X-Application': 'SHOPMALLAFRIK',
      };
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.user,
        headers: header,
        // body: body,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("USER DETAILS RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getItems() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.getItems,
        headers: {
          // 'Authorization': 'Token $token',
          'X-Application': 'SHOPMALLAFRIK',
        },
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getCategories() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.getCategories,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getFeatures() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.getFeatures,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getPurposes() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.getPurposes,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getOrders() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';

    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.getOrders,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getOrder({
    required String orderId,
  }) async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.getOrder(orderId),
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> placeOrder({
    required String currencyCode,
    required String currencyName,
    required String currencySymbol,
  }) async {
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };
    try {
      var body = {
        'currencyCode': currencyCode,
        'currencyName': currencyName,
        'currencySymbol': currencySymbol,
      };
      debugPrint("BODY::: $body");
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.currencies,
        body: body,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getCurrencies() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';

    try {
      dynamic resp = await ApisCaller.instance.getData(
          path: ApiPaths.currencies,
          builder: (data) {
            debugPrint("Data $data");
            return data;
          },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getConfigs({
    required String code
}) async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';

    try {
      dynamic resp = await ApisCaller.instance.getData(
          path: '${ApiPaths.configs}$code/',
          builder: (data) {
            debugPrint("Data $data");
            return data;
          },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getFX() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.fx,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getUnits() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.units,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> receipts() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.receipts,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> addCurrency({
    required String currencyCode,
    required String currencyName,
    required String currencySymbol,
  }) async {
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };
    try {
      var body = {
        'currencyCode': currencyCode,
        'currencyName': currencyName,
        'currencySymbol': currencySymbol,
      };
      debugPrint("BODY::: $body");
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.currencies,
        body: body,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> addUnit({
    required String unitName,
    required String unitCode,
    required String unitSymbol,
    required String unitType,
    String unitDescription = '',
  }) async {
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };
    try {
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.units,
        body: {
          'unitName': unitName,
          'unitCode': unitCode,
          'unitSymbol': unitSymbol,
          'unitType': unitType,
          'unitDescription': unitDescription,
          'active': '1',
        },
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> addFx({
    required String sendCurrency,
    required String receiveCurrency,
    required String exchangeRate,
  }) async {
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };
    try {
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.fx,
        body: {
          'sendCurrency': sendCurrency,
          'receiveCurrency': receiveCurrency,
          'exchangeRate': exchangeRate,
          'active': '1',
        },
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> addConfiguration({
    required String processConfigId,
    required String businessName,
    required String businessAddress,
    required String businessEmail,
    required String businessPhone,
    required String processCode,
    required String defaultCurrency,
    required String shippingMode,
    required String weightUnit,
    required String customRate,
    required String customRateUnit,
    required String shippingMargin,
    required String shippingMarginUnit,
    required String handlingFee,
    required String handlingFeeUnit,
    required String sellerShipperDeliveryFee,
    required String sellerShipperDeliveryFeeUnit,
  }) async {
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };
    try {
      dynamic resp = await ApisCaller.instance.putData(
        path: '${ApiPaths.configs}$processConfigId/',
        body: {
          'businessName': businessName,
          'businessAddress': businessAddress,
          'businessEmail': businessEmail,
          'businessPhone': businessPhone,
          'processCode': processCode,
          'defaultCurrency': defaultCurrency,
          'shippingMode': shippingMode,
          'weightUnit': weightUnit,
          'customRate': customRate,
          'customRateUnit': customRateUnit,
          'shippingMargin': shippingMargin,
          'shippingMarginUnit': shippingMarginUnit,
          'handlingFee': handlingFee,
          'handlingFeeUnit': handlingFeeUnit,
          'sellerShipperDeliveryFee': sellerShipperDeliveryFee,
          'sellerShipperDeliveryFeeUnit': sellerShipperDeliveryFeeUnit,
          'active': '1',
        },
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getReceipts() async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.receipts,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> addReceipt({
    required String receiptCode,
    required String receiptName,
    required String createdBy,
    required bool active,
    required List<RecordModel> items,
  }) async {
    try {
      var body = {
        'receiptCode': receiptCode,
        'receiptName': receiptName,
        'createdBy': createdBy,
        'active': active ? '1' : '0',
        'items': items.map((item) => {
          'itemName': item.recordName,
          'weight': item.weight,
          'itemCost': item.recordCost,
          'quantity': item.quantity,
          'deliveryFee': item.deliveryFee,
        }).toList(),
      };

      var header = {
        // 'Authorization': 'Token $token',
        'X-Application': 'SHOPMALLAFRIK',
      };
      dynamic resp = await ApisCaller.instance.postData(
        path: ApiPaths.receipts,
        body: body,
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch (e) {
      debugPrint("An error occurred $e");
      return false;
    }
  }

  static Future<dynamic> getRecords({
    required String receiptId
}) async {
    // await initLocalStorage();
    // var token = localStorage.getItem('token') ?? '0';
    var header = {
      // 'Authorization': 'Token $token',
      'X-Application': 'SHOPMALLAFRIK',
    };

    try {
      dynamic resp = await ApisCaller.instance.getData(
        path: ApiPaths.records(receiptId: receiptId),
        headers: header,
        builder: (data) {
          debugPrint("Data $data");
          return data;
        },
      );
      debugPrint("RESPONSE::: $resp");
      return resp;
    } catch(e){
      debugPrint("An error occurred $e");
      return false;
    }
  }
}