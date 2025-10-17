import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_amira_route/Api/api_constants.dart';
import 'package:news_amira_route/Api/end_points.dart';
import 'package:news_amira_route/models/news_response_model.dart';
import 'package:news_amira_route/models/source_response_model.dart';

class ApiManager {
  // https://newsapi.org/v2/top-headlines/sources?apiKey=a85bfb7c884840f0962ccad1cd7c8d64&category=science

  static Future<SourceResponseModel?> getSources(String categoryId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourcesApi, {
      "apiKey": ApiConstants.secondApiKey,
      "category": categoryId,
    });
    http.Response response = await http.get(url);

    try {
      // response body
      String responseBody = response.body;
      // convert the response body (String) to json
      var json = jsonDecode(responseBody);
      // convert json to our model
      return SourceResponseModel.fromJson(json);
    } catch (e) {
      throw e;
    }
  }

  static Future<NewsResponseModel?> getNews(String sourceId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.newsApi, {
      "apiKey": ApiConstants.secondApiKey,
      "sources": sourceId,
    });
    http.Response response = await http.get(url);

    try {
      var json = jsonDecode(response.body);
      return NewsResponseModel.fromJson(json);
    } catch (e) {
      throw e;
    }
  }
}
