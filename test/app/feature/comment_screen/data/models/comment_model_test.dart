import 'package:flutter_test/flutter_test.dart';
import 'package:comments_app/app/feature/comment_screen/data/models/comment_model.dart';

void main() {
  group('CommentModel', () {
    final tCommentJson = {
      'postId': 1,
      'id': 1,
      'name': 'Test Name',
      'email': 'test@email.com',
      'body': 'Test Body',
    };

    final tCommentModel = CommentModel(
      postId: 1,
      id: 1,
      name: 'Test Name',
      email: 'test@email.com',
      body: 'Test Body',
    );

    test('fromJson should return a valid model', () {
      final result = CommentModel.fromJson(tCommentJson);
      expect(result.id, tCommentModel.id);
      expect(result.name, tCommentModel.name);
    });

    test('toJson should return a JSON map containing proper data', () {
      final result = tCommentModel.toJson();
      expect(result, tCommentJson);
    });

    test('copyWith should return a modified model', () {
      final result = tCommentModel.copyWith(name: 'New Name');
      expect(result.name, 'New Name');
      expect(result.id, tCommentModel.id);
    });
  });
}
