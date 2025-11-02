import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:livraria/models/book_model.dart';

class OpenLibraryService {
  Future<List<Book>> searchBooks(String query) async {
    try {
      final url = Uri.parse('https://openlibrary.org/search.json?q=$query');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final docs = data['docs'] as List;
        return docs.map((json) => Book.fromJson(json)).toList();
      } else {
        throw Exception('Erro ao buscar livros. Código: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Falha na requisição: $e');
    }
  }
}
