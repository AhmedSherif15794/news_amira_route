import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_amira_route/api/api_constants.dart';
import 'package:news_amira_route/api/end_points.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';
import 'package:news_amira_route/data/models/the_news_api_news_model.dart';
import 'package:news_amira_route/data/models/the_news_api_source_model.dart';

class HttpApiManager {
  // https://newsapi.org/v2/top-headlines/sources?apiKey=a85bfb7c884840f0962ccad1cd7c8d64&category=science
  /*
  https://api.thenewsapi.com/v1/news/sources?
  api_token=dUgDaW5sCMLJcH8PyxyDfkigr2A5yXvCjZGbSl0x
  &language=ar 
  */

  // second api
  static Future<TheNewsApiSourceModel?> getTheNewsApiSources({
    required String categoryId,
    required String languageCode,
  }) async {
    try {
      Uri url =
          Uri.https(ApiConstants.apiNewsBaseUrl, EndPoints.newsApiSourcesApi, {
            "api_token": ApiConstants.secondapiToken,
            "categories": categoryId,
            "language": languageCode,
          });
      http.Response response = await http.get(url);
      Map<String, dynamic> json = jsonDecode(response.body);
      return TheNewsApiSourceModel.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  // second api
  static Future<TheNewsApiNewsModel?> getTheNewsApiNews({
    required String sourceId,
    required int page,
  }) async {
    try {
      Uri url =
          Uri.https(ApiConstants.apiNewsBaseUrl, EndPoints.newsApiNewsApi, {
            "api_token": ApiConstants.secondapiToken,
            "source_ids": sourceId,
            "page": page.toString(),
          });
      http.Response response = await http.get(url);
      Map<String, dynamic> json = jsonDecode(response.body);
      return TheNewsApiNewsModel.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  // first api
  Future<SourceResponseModel?> getSourcesByCategory({
    required String categoryId,
  }) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourcesApi, {
        "apiKey": ApiConstants.khaledApiKey,
        "category": categoryId,
      });
      http.Response response = await http.get(url);
      // response body
      String responseBody = response.body;
      // convert the response body (String) to json
      var json = jsonDecode(responseBody);
      // convert json to our model
      return SourceResponseModel.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  // first api
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    required int page,
  }) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
        "apiKey": ApiConstants.khaledApiKey,
        "sources": sourceId,
        "page": page.toString(),
        "pageSize": 20.toString(),
      });
      http.Response response = await http.get(url);
      var json = jsonDecode(response.body);
      return NewsResponseModel.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

  // first api
  Future<NewsResponseModel?> getNewsByquery({
    required int page,
    required String query,
  }) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
        "apiKey": ApiConstants.khaledApiKey,
        "q": query,
        "page": page.toString(),
        "pageSize": 20.toString(),
      });
      http.Response response = await http.get(url);
      var json = jsonDecode(response.body);
      return NewsResponseModel.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
