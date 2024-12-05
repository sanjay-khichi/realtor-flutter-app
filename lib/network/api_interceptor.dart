import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';




late String _newAccessToken = "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJmcmVzaCI6dHJ1ZSwiaWF0IjoxNzAyMDA5MjU0LCJqdGkiOiIyODZhMTA5ZS00NjgzLTRhMGYtYmEyMC1hZjg2YWRiNWFhOTEiLCJ0eXBlIjoiYWNjZXNzIiwic3ViIjoiMTU1ODAwMGItYzU4ZS00Yzc0LTg0ZDgtN2Y2MTgyOGNiNjQ5IiwibmJmIjoxNzAyMDA5MjU0LCJleHAiOjE3MDIwMTI4NTQsImdyb3VwIjoiVVNFUiIsInNpZCI6IjE1NTgwMDBiLWM1OGUtNGM3NC04NGQ4LTdmNjE4MjhjYjY0OSIsInR5cCI6ImF0In0.9zXtp82j-BZMaCTjFFwzp4pIbjzlVq9xZuJGrB8IsdY";
String get getNewAccessTokenValue =>_newAccessToken;
set setNewAccessToken(String val){
  _newAccessToken = val;

}
Future<Dio> getAppInterceptor() async{


  final token= await FirebaseAuth.instance.currentUser?.getIdToken();
  print("=====================token=============");
  print(token);
  var header = {
    'authorization': token,
    // 'accept': 'application/json'
  };


  Duration timeoutDuration = const Duration(milliseconds: 30000);
  BaseOptions options = BaseOptions(
    headers: header,
  );


  Dio dio = Dio(options);
  //dio.interceptors.add(PrettyDioLogger());
  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (RequestOptions options, handler) async {
      return handler.next(options);
    },
    onResponse: (Response response, handler) async {
      return handler.next(response);
    },
    onError: (e, handler) async {
      e.requestOptions.headers.forEach((key, value) {

      });
      return handler.next(e);
    },
  ));

  return dio;
}