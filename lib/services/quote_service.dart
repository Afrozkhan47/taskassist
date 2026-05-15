import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteService {
  static const String _url = 'https://api.quotable.io/random';

  Future<Map<String, String>> getRandomQuote() async {
    try {
      final response = await http.get(Uri.parse(_url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return {
          'content': data['content'],
          'author': data['author'],
        };
      } else {
        return _fallbackQuote();
      }
    } catch (e) {
      return _fallbackQuote();
    }
  }

  Map<String, String> _fallbackQuote() {
    return {
      'content': 'The secret of getting ahead is getting started.',
      'author': 'Mark Twain',
    };
  }
}
