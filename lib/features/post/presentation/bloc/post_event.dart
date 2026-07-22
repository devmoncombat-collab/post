abstract class PostEvent {}

class LoadPosts extends PostEvent {}

class RefreshPosts extends PostEvent {}

class CreatePost extends PostEvent {
  final String id;
  final String avatar;

  CreatePost({
    required this.id,
    required this.avatar, required String body, required String title,
  });
}

class DeletePost extends PostEvent {
  final String postId;

  DeletePost(this.postId);
}

class UpdatePost extends PostEvent {
  final String postId;
  final String avatar;
  final String createAt;

  UpdatePost({
    required this.postId,
    required this.avatar,
    required this.createAt,
  });
}