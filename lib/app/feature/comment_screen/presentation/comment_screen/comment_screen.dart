import 'package:comments_app/app/feature/comment_screen/presentation/comment_cubit/comments_cubit.dart';
import 'package:comments_app/app/feature/comment_screen/presentation/comment_cubit/comments_state.dart';
import 'package:comments_app/app/feature/comment_screen/presentation/comment_screen/widget/comment_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CommentsPage extends StatelessWidget {
  const CommentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CommentsCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Comments'),
        actions: [
          IconButton(
            onPressed: cubit.load,
            icon: const Icon(Icons.download),
            tooltip: 'Fetch',
          ),
          IconButton(
            onPressed: cubit.reset,
            icon: const Icon(Icons.delete_forever),
            tooltip: 'Reset (clear hydrated)',
          ),
        ],
      ),
      body: BlocBuilder<CommentsCubit, CommentsState>(
        builder: (context, state) {
          if (state.status == CommentsStatus.initial) {
            return Center(
              child: ElevatedButton(
                onPressed: cubit.load,
                child: const Text('Load Comments'),
              ),
            );
          }

          if (state.status == CommentsStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == CommentsStatus.failure) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(state.errorMessage ?? 'Something went wrong'),
                    const SizedBox(height: 12),
                    ElevatedButton(onPressed: cubit.load, child: const Text('Retry')),
                  ],
                ),
              ),
            );
          }

          // success
          if (state.items.isEmpty) {
            return const Center(child: Text('No comments'));
          }

          return RefreshIndicator(
            onRefresh: cubit.load,
            child: ListView.separated(
              itemCount: state.items.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) => CommentTile(comment: state.items[i]),
            ),
          );
        },
      ),
    );
  }
}
