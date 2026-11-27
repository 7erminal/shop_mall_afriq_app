import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_mall_afrik/index.dart';

class ApisCaller {
  ApisCaller._() {
    dio = Dio(
      BaseOptions(
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 60), // 60 seconds
        receiveTimeout: const Duration(seconds: 60), // 60 seconds
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        // Attach the in-memory access token to every authenticated request.
        // Re-login first when the token has already expired so a fresh token
        // is always sent.
        onRequest: (options, handler) async {
          final isPublic = _isPublicPath(options.path);
          if (!isPublic && systemBloc.isLoggedIn) {
            if (systemBloc.isTokenExpired && !_refreshing) {
              _refreshing = true;
              try {
                debugPrint("Access token expired, refreshing...");
                await AuthService().refreshAccessToken();
              } finally {
                _refreshing = false;
              }
            }
            if (systemBloc.accessToken.isNotEmpty) {
              options.headers['Authorization'] =
                  'Bearer ${systemBloc.accessToken}';
            }
          }
          handler.next(options);
        },
        // If the server rejects a request with 401 the token has expired
        // mid-flight. Use the refresh token to issue a new access token and
        // retry the failed request once.
        onError: (error, handler) async {
          if (error.response?.statusCode == 401 &&
              !_refreshing &&
              systemBloc.isLoggedIn) {
            _refreshing = true;
            try {
              debugPrint("Received 401, refreshing access token...");
              final ok = await AuthService().refreshAccessToken();
              if (ok && !_isPublicPath(error.requestOptions.path)) {
                error.requestOptions.headers['Authorization'] =
                    'Bearer ${systemBloc.accessToken}';
                final response = await dio.fetch(error.requestOptions);
                return handler.resolve(response);
              }
            } finally {
              _refreshing = false;
            }
          }
          handler.next(error);
        },
      ),
    );
  }

  static final instance = ApisCaller._();

  late Dio dio;

  bool _refreshing = false;

  static bool _isPublicPath(String path) =>
      path == ApiPaths.login || path == ApiPaths.register;

  // get data from api
  Future<T> getData<T>({
    required String path,
    Map<String, String>? queryParameters,
    required T Function(dynamic data) builder,
    Map<String, dynamic>? headers
  }) async {
    try {
      debugPrint("api path: $path ... ");
      debugPrint("parameters are $queryParameters");
      Response response = await dio.get(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return builder(response.data);
    } catch (e) {
      debugPrint(e.toString());
      final errorMessage = Exceptions.errorMessage(e);
      final failure = ServerFailure(message: errorMessage);
      return builder(failure);
    }
  }

  // post data to api
  Future<T> postData<T>({
    required String path,
    dynamic queryParameters,
    Map<String, dynamic>? body,
    required T Function(dynamic data) builder,
    Map<String, dynamic>? headers
  }) async {
    try {
      debugPrint("api path: $path ... ");
      // debugPrint("User token is ${userActor.userModel.token}");
      debugPrint("Params are $body or $queryParameters");
      // debugPrint();
      Response response = await dio.post(
        // options: Options(headers: {
        //   HttpHeaders.contentTypeHeader: "application/json",
        // }),
        path,
        // data: queryParameters,
        data: queryParameters ?? body,
        options: Options(headers: headers),
      );
      return builder(response.data);
    } catch (e) {
      debugPrint("Error RECEIVED");
      debugPrint(e.toString());
      final errorMessage = Exceptions.errorMessage(e);
      final failure = ServerFailure(message: errorMessage);
      return builder(failure);
    }
  }

  // put data to api
  Future<T> putData<T>({
    required String path,
    Map<String, String>? queryParameters,
    Map<String, dynamic>? body,
    required T Function(dynamic data) builder,
    Map<String, dynamic>? headers
  }) async {
    try {
      debugPrint("api path: $path ... ");

      debugPrint("Params are $body or $queryParameters");
      Response response = await dio.put(
        path,
        queryParameters: queryParameters,
        data: body,
        // options: Options(headers: {
        //   // 'Authorization': "Bearer ${userActor.userModel.token}"
        // }),
        options: Options(headers: headers),
      );
      return builder(response.data);
    } catch (e) {
      // debugPrint(e.toString());
      final errorMessage = Exceptions.errorMessage(e);
      final failure = ServerFailure(message: errorMessage);
      return builder(failure);
    }
  }

  // patch data to api
  Future<T> patchData<T>({
    required String path,
    Map<String, String>? queryParameters,
    Map<String, dynamic>? body,
    required T Function(dynamic data) builder,
    Map<String, dynamic>? headers
  }) async {
    try {
      debugPrint("api path: $path ... ");
      Response response = await dio.patch(
        path,
        queryParameters: queryParameters,
        data: body,
        options: Options(headers: headers),
      );
      return builder(response.data);
    } catch (e) {
      // debugPrint(e.toString());
      final errorMessage = Exceptions.errorMessage(e);
      final failure = ServerFailure(message: errorMessage);
      return builder(failure);
    }
  }

  // delete data from api
  Future<T> deleteData<T>({
    required String path,
    Map<String, String>? queryParameters,
    required T Function(dynamic data) builder,
    Map<String, dynamic>? headers
  }) async {
    try {
      debugPrint("api path: $path ... ");
      Response response = await dio.delete(
        path,
        queryParameters: queryParameters,
        options: Options(headers: headers),
      );
      return builder(response.data);
    } catch (e) {
      // debugPrint(e.toString());
      final errorMessage = Exceptions.errorMessage(e);
      final failure = ServerFailure(message: errorMessage);
      return builder(failure);
    }
  }
}