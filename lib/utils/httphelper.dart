//Make API calls to our API
import 'package:http/http.dart' as http;
import 'dart:convert'; //for encode and decode of JSON
//api.dart.dev to look up convert
import 'package:data/models/quotes.dart';
//our data model

class HttpHelper {
  // await HttpHelper.getQuotes();
  static String baseurl = 'https://dummyjson.com';
  static String endpoint = '/quotes';

  static Future<List<Quote>> getQuotes() async {
    //no access to 'this' or a particular instance
    //unless the instance is passed to the function
    Uri url = Uri.parse('$baseurl$endpoint');
    String apikey = 'khjfkjaskfjhkahjdkfjhsjkfhskdhfksh';
    Map<String, String> headers = {'X-API-Key': apikey};

    http.Response response = await http.get(url, headers: headers);

    //optional delay for demo/testing
    await Future.delayed(Duration(seconds: 3));
    if (response.statusCode == 200) {
      //all good
      List<Map<String, dynamic>> dataList = jsonDecode(
        response.body,
      )['quotes'].whereType<Map<String, dynamic>>().toList();
      //whereType() returns an Iterable not a List

      List<Quote> quotes = dataList.map((item) => Quote.fromMap(item)).toList();
      //map() returns an Iterable not a List
      return quotes;
    } else {
      //so sad
      throw Exception('Such Sad. No Quotes.');
    }
  }
}
