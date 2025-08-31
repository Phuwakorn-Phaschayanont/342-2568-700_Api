import 'package:http/http.dart' as http;
import 'series.dart';
import 'dart:convert';

class Apiservices {
  // Add your API service methods here

  Future<Seriesapi> requestSeries(String nameSeries) async {
    String apiUrl = 'http://api.tvmaze.com/singlesearch/shows?q=$nameSeries';
    try {
      return await http
        .get(Uri.parse(apiUrl))
        .then((value) {
          if (value.statusCode == 200) {
            // If the server returns an OK response, parse the JSON
            return processResponse(value.body);
          } else {
            // If the server did not return a 200 OK response, throw an exception
            throw Exception('Failed to load series data');
          }
        });
    } catch (e) {
      // Handle any exceptions that occur during the request
      throw Exception('Failed to get series: $e');
    }    
  }

  Seriesapi processResponse(String responseBody) {
    return Seriesapi.fromJson(jsonDecode(responseBody));
  }
}
