import 'package:comments_app/app/feature/comment_screen/domain/usecases/get_comments.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'comments_state.dart';

class CommentsCubit extends HydratedCubit<CommentsState> {
  final GetComments getCommentsUseCase = GetComments();

  CommentsCubit() : super(const CommentsState.initial());

  Future<void> load() async {
    emit(state.copyWith(status: CommentsStatus.loading, clearError: true));

    try {
      final items = await getCommentsUseCase.getComments();
      emit(state.copyWith(status: CommentsStatus.success, items: items));
    } catch (e) {
      emit(state.copyWith(status: CommentsStatus.failure, errorMessage: e.toString()));
    }
  }

  Future<void> reset() async {
    emit(const CommentsState.initial());
    await HydratedBloc.storage.clear();
  }

  @override
  CommentsState? fromJson(Map<String, dynamic> json) {
    try {
      return CommentsState.fromJson(json);
    } catch (_) {
      return const CommentsState.initial();
    }
  }

  @override
  Map<String, dynamic>? toJson(CommentsState state) => state.toJson();
}
