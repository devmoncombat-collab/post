import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/post_bloc.dart';
import '../bloc/post_state.dart';
import 'create_post_screen.dart';

class PostListScreen extends StatelessWidget {
  const PostListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.all(22.0),
          child: const Text('Liste des posts', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
        ),
        backgroundColor: const Color.fromARGB(255, 22, 220, 247),
        toolbarHeight: 80,
        
      ),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.list),
          label: 'Posts',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'details',
        ),
      ],),

      body: BlocConsumer<PostBloc, PostState>(
        listener: (context, state) {
          if (state is PostFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
              ),
            );
          }
        },

        builder: (context, state) {
          print(state);
          if (state is PostLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is PostLoadedState) {
            if (state.posts.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                final currentIndex = state.posts[index];

                return Card( child: Text(currentIndex.id),
                
                 
                );
                
              },
            );
          }

          if (state is PostFailureState) {
            return Padding(padding: const EdgeInsets.all(25.0),
              
              child: Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            );
          }

          return const Center(
            child: Text('Chargement...'),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color.fromARGB(255, 13, 151, 175),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CreatePostScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}