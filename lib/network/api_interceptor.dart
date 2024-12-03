import 'package:dio/dio.dart';

class DioClient {
  late Dio _dio;
  String? _accessToken = 'INITIAL_ACCESS_TOKEN';
  String? _refreshToken = 'INITIAL_REFRESH_TOKEN';
  final String _BASE_URL = 'https://postman-rest-api-learner.glitch.me/';
  DioClient() {
    _dio = Dio(BaseOptions(
      baseUrl: _BASE_URL,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Add the Authorization header to each request
        if (_accessToken != null) {
          options.headers['Authorization'] = 'Bearer $_accessToken';
        }
        print('Request: ${options.method} ${options.uri}');
        handler.next(options); // Continue the request
      },
      onResponse: (response, handler) {
        // Handle response
        print('Response: ${response.statusCode} - ${response.data}');
        handler.next(response); // Continue the response
      },
      onError: (DioException error, handler) async {
        // Handle errors
        if (error.response?.statusCode == 401) {
          // Token expired, try to refresh it
          final isRefreshed = await _refreshAccessToken();
          if (isRefreshed) {
            // Retry the failed request
            final options = error.requestOptions;
            options.headers['Authorization'] = 'Bearer $_accessToken';
            try {
              final response = await _dio.fetch(options);
              return handler.resolve(response); // Retry succeeded
            } catch (e) {
              print('Retry failed: $e');
              return handler.next(error); // Retry failed, pass the error
            }
          }
        }
        print('Error: ${error.message}');
        handler.next(error); // Continue with the error
      },
    ));
  }

  /// Method to refresh the access token
  Future<bool> _refreshAccessToken() async {
    try {
      final response = await Dio().post(
        'https://api.example.com/auth/refresh',
        data: {'refresh_token': _refreshToken},
      );
      if (response.statusCode == 200) {
        _accessToken = response.data['access_token'];
        print('Token refreshed: $_accessToken');
        return true;
      }
    } catch (e) {
      print('Token refresh failed: $e');
    }
    return false; // Refresh failed
  }

  Dio get dio => _dio;
}
