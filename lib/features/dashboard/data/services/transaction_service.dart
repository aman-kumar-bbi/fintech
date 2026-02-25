import 'dart:convert';
import 'package:http/http.dart' as http;

class TransactionService {
  Future<List<dynamic>> fetchTransactions() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load transactions');
    }
  }
}
