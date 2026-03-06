import 'package:comments_app/app/feature/comment_screen/data/models/comment_model.dart';

abstract class CommentsRepository {
  Future<List<CommentModel>> getComments();
}
