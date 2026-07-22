
import 'package:evaluation/features/post/data/models/post_model.dart';
import 'package:evaluation/features/post/data/services/post_api_service.dart';
import 'package:evaluation/features/post/domain/entities/post.dart';
import 'package:evaluation/features/post/domain/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostApiService api;

  PostRepositoryImpl(this.api);

  @override
  Future<Post> createPost(Post post) async {
    try {
      final newPost = PostModel(
        id: post.id,
        avatar: post.avatar,
        createAt: post.createAt,
      );
      return await api.apiCreatePost(newPost);
    } catch (e) {
      return throw Exception("Une erreur c'est produite sur la création");
    }
  }

  @override
  Future<void> deletePost(String id) async {
    try {
      await api.apiDeletePost(id);
    } catch (e) {
      throw Exception("Une erreur c'est produite sur la suppression");
    }
  }

  @override
  Future<List<Post>> getAllPots() async {
    try {
      return await api.apiGetAllPosts();
    } catch (e) {
      return throw Exception("Une erreur c'est produite lors de la lecture");
    }
  }

  @override
  Future<Post> updatePost(Post post) async {
    try {
      final nouveau = PostModel(
        id: post.id,
        avatar: post.avatar,
        createAt: post.createAt, 
      );
      return await api.apiUpdatePost(nouveau);
    } catch (e) {
      return throw Exception("Une erreur c'est produite sur la mise à jour");
    }
  }
}
