import '../entities/post.dart';

abstract class PostRepository {
 


 
  Future<List<Post>> getAllPots();

  Future<Post> createPost(Post post);

  Future<Post> updatePost(Post post);

  Future<void> deletePost(String poteId);
}
