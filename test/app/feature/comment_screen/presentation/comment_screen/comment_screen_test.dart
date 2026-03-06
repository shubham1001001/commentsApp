import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:comments_app/app/feature/comment_screen/presentation/comment_screen/comment_screen.dart';
import 'package:comments_app/app/feature/comment_screen/presentation/comment_cubit/comments_cubit.dart';
import 'package:comments_app/app/feature/comment_screen/presentation/comment_cubit/comments_state.dart';
import '../../../../../mock_hydrated_storage.dart';

class MockCommentsCubit extends MockCubit<CommentsState> implements CommentsCubit {}

void main() {
  late MockCommentsCubit mockCubit;

  setUp(() {
    setupMockStorage();
    mockCubit = MockCommentsCubit();
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: BlocProvider<CommentsCubit>.value(
        value: mockCubit,
        child: const CommentsPage(),
      ),
    );
  }

  testWidgets('renders initial state with Load button', (WidgetTester tester) async {
    when(() => mockCubit.state).thenReturn(const CommentsState.initial());

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.text('Load Comments'), findsOneWidget);
  });

  testWidgets('renders loading indicator when state is loading', (WidgetTester tester) async {
    when(() => mockCubit.state).thenReturn(
      const CommentsState.initial().copyWith(status: CommentsStatus.loading),
    );

    await tester.pumpWidget(createWidgetUnderTest());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
