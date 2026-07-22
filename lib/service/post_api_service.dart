import 'package:dio/dio.dart';
import 'package:evaluation/features/post/data/models/post_model.dart';


class PostApiService {
  final Dio dio = Dio();

  final String url =
      "https://6a31709f7bc5e1c61265c177.mockapi.io/test/api/";

  Future<List<PostModel>> getPosts() async {
    try {
      final response = await dio.get(url);
      print("Api:${response.data}");

      if (response.statusCode == 200) {
        final List data = response.data;

        return data
            .map((json) => PostModel.fromJson(json))
            .toList();
      }

      throw Exception('Erreur lors du chargement des posts');
    } catch (e) {
      throw Exception('Erreur API : $e');
    }
  }
}