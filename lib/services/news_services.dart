import "dart:convert";

import "package:http/http.dart" as http;
import "package:newasapp/model/news_model.dart";
class NewsServices{
Future<List<NewsModel>> fetchNews() async {        // return List<NewsModel> not void
    try {
      final response = await http.get(
        Uri.parse('http://192.168.1.34:8082/api/News'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);  // decode as List
        return jsonList
            .map((item) => NewsModel.fromJson(item))                // each item → NewsModel
            .toList();                                              // convert to List
      } else {
        final error = json.decode(response.body);
        throw Exception(error['message'] ?? 'Failed to fetch news (${response.statusCode})');
      }

    } catch (e) {
      throw Exception(' error: $e');
    }
  }
  // Simulate a network call
}
