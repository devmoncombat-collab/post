import 'package:dio/dio.dart';

import '../models/post_model.dart';

class PostApiService {
  final Dio dio = Dio();
  final url = "https://6a2f4979c9776ca6c0c55d96.mockapi.io/posts";


   // récupérer tous les posts
  Future<List<PostModel>> apiGetAllPosts() async {
    final reponse = await dio.get(url);
    return (reponse.data as List).map((e) => PostModel.fromJson(e)).toList();
  }

  // créer un post
  Future<PostModel> apiCreatePost(PostModel post) async {
    final response = await dio.post(url, data: post.toJson());
    return PostModel.fromJson(response.data);
  }

  // modifier
  Future<PostModel> apiUpdatePost(PostModel post) async {
    final response = await dio.put("$url/${post.id}", data: post.toJson());
    return PostModel.fromJson(response.data);
  }

  // suprimer
  Future<void> apiDeletePost(String postId) async {
    await dio.delete("$url/$postId");
  }
}
