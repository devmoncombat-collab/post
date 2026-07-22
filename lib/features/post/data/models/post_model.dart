
import 'package:evaluation/features/post/domain/entities/post.dart';

class PostModel extends Post {
  PostModel({
    required super.id,
    required super.avatar,
    required super.createAt,
  }) : super();

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id']?.toString() ?? '',
      avatar: json['avatar'] ?? '',
      createAt: json['createdAt']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'avatar': avatar,
      'createdAt': createAt,
    };
  }

  PostModel copyWith({
    String? id,
    String? avatar,
    String? createAt,
  }) {
    return PostModel(
      id: id ?? this.id,
      avatar: avatar ?? this.avatar,
      createAt: createAt ?? this.createAt,
    );
  }
}
