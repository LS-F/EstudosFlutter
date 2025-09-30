import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:playgroundflutter/model/topList_Model.dart';

class ApiService {
  static const _base = 'https://api.themoviedb.org/3/movie/top_rated?language=pt-BR&page=7';

  static Future<List<ToplistModel>> fetchTopListModel() async {
    final uri = Uri.parse('$_base');
    final res = await http.get(uri,
       headers: {
        "Authorization": "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJmOWRjOTY4MTc2YjhhNTlmOTgyNjVlYjdkMzNhYjRjYSIsIm5iZiI6MTc0ODM5MTIyMS40NCwic3ViIjoiNjgzNjU1MzVkZDA3NjQ1Y2MwMDM4MDQxIiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.d6N4BzwznCRiFEosCUCN3MD-RV7Be2Ri9KVx9hgR_V0",
        "Content-Type": "application/json",
        "language": "pt-BR",
      },
    ).timeout(const Duration(seconds: 10));
 if (res.statusCode != 200) {
      throw Exception('Erro ${res.statusCode}: ${res.body}');
    }

    final Map<String, dynamic> data = jsonDecode(res.body);
    final List results = (data['results'] as List);

    return results
        .cast<Map<String, dynamic>>()
        .map((e) => ToplistModel.fromJson(e))
        .toList();
  }
}
