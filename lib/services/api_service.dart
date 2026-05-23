import 'package:dio/dio.dart';
import '../models/post.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Post>> getPosts() async {
    final response = await _dio.get('/posts');
    final List data = response.data as List;
    return data.map((item) => Post.fromJson(item)).toList();
  }
}
