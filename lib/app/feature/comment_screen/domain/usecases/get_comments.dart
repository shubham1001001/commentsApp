import 'package:comments_app/app/feature/comment_screen/data/models/comment_model.dart';
import 'package:comments_app/app/feature/comment_screen/data/repositories/comments_repository_impl.dart';
import 'package:comments_app/app/feature/comment_screen/domain/repositories/comment_repository.dart';

class GetComments {
  final CommentsRepository repo = CommentsRepositoryImpl();

  Future<List<CommentModel>> getComments() async {
    return await repo.getComments();
  }
}
