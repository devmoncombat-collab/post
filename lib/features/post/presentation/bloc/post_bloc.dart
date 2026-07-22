import 'package:evaluation/features/post/domain/repositories/post_repository.dart';
import 'package:evaluation/features/post/presentation/bloc/post_event.dart';
import 'package:evaluation/features/post/presentation/bloc/post_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repos;

  PostBloc({required this.repos}) : super(PostInitialState()) {
    on<LoadPosts>(_onLoadPosts);
  }

  Future<void> _onLoadPosts(
    LoadPosts event,
    Emitter<PostState> emit,
  ) async {
    emit(PostLoadingState());

    try {
      final posts = await repos.getAllPots();
      print("bloc $posts");

      emit(PostLoadedState(posts));
    } catch (e) {
      emit(PostFailureState(e.toString()));
    }
  }
  
}