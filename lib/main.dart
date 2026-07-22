import 'package:evaluation/features/post/data/repositories/post_repository_impl.dart';
import 'package:evaluation/features/post/data/services/post_api_service.dart';
import 'package:evaluation/features/post/presentation/bloc/post_bloc.dart';
import 'package:evaluation/features/post/presentation/bloc/post_event.dart';
import 'package:evaluation/features/post/presentation/pages/post_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<PostBloc>(
          create: (_) => PostBloc(
            repos: PostRepositoryImpl(
              PostApiService(),
            ),
          )..add(LoadPosts()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'evaluationApp',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),
      home: const PostListScreen(),
    );
  }
}