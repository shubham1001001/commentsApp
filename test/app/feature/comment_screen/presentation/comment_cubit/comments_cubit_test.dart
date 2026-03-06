import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:comments_app/app/feature/comment_screen/presentation/comment_cubit/comments_cubit.dart';
import 'package:comments_app/app/feature/comment_screen/presentation/comment_cubit/comments_state.dart';
import 'package:comments_app/app/feature/comment_screen/data/models/comment_model.dart';
import '../../../../../mock_hydrated_storage.dart';

void main() {
  setUp(() {
    setupMockStorage();
  });

  group('CommentsCubit', () {
    test('initial state is correct', () {
      final cubit = CommentsCubit();
      expect(cubit.state, const CommentsState.initial());
    });

    // In a real project, we would inject GetComments to mock it.
    // Here we test the reset functionality which doesn't depend on network.
    
    blocTest<CommentsCubit, CommentsState>(
      'reset() emits initial state',
      build: () => CommentsCubit(),
      act: (cubit) => cubit.reset(),
      expect: () => [const CommentsState.initial()],
    );
  });
}
