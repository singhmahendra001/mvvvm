import 'dart:io';
import 'package:mvvvmarch/data/app_excaption.dart';
import 'package:mvvvmarch/data/network/BaseApiServices.dart';
import 'package:http/http.dart' as http;

class NetworkApiServices extends BaseApiServices {
  @override
  Future getGetApiResponse(String url) async{
   dynamic responseJson;
    try {
      final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      // TODO
      throw FetchDataException("No Internet Connection");
    }
    return responseJson;
  }
  @override
  Future getPostApiResponse(String url,dynamic data) async{
    dynamic responseJson;
    try {
      http.Response response=await http.post(
        Uri.parse(url),
        body: data
      ).timeout(Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      // TODO
      throw FetchDataException("No Internet Connection");
    }
    return responseJson;
  }
  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
      dynamic responseJson = response.body;
      return responseJson;
      case 400:
      throw BadRequestException(response.body.toString());
      case 404:
      throw unauthorizedException(response.body.toString());
      default:
      throw FetchDataException("Error Accured while communicating with server with status code ${response.statusCode}");
    }
  }
  }
