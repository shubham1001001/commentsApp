import 'package:comments_app/app/feature/comment_screen/data/models/comment_model.dart';
import 'package:equatable/equatable.dart';

enum CommentsStatus { initial, loading, success, failure }

class CommentsState extends Equatable {
  final CommentsStatus status;
  final List<CommentModel> items;
  final String? errorMessage;

  const CommentsState({
    required this.status,
    required this.items,
    required this.errorMessage,
  });

  const CommentsState.initial()
    : status = CommentsStatus.initial,
      items = const [],
      errorMessage = null;

  CommentsState copyWith({
    CommentsStatus? status,
    List<CommentModel>? items,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CommentsState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, items, errorMessage];

  // Hydration serialization
  Map<String, dynamic> toJson() => {
    'status': status.name,
    'errorMessage': errorMessage,
    'items': items
        .map(
          (c) => {
            'id': c.id,
            'postId': c.postId,
            'name': c.name,
            'email': c.email,
            'body': c.body,
          },
        )
        .toList(),
  };

  static CommentsState fromJson(Map<String, dynamic> json) {
    final statusStr = (json['status'] as String?) ?? CommentsStatus.initial.name;
    final status = CommentsStatus.values.firstWhere(
      (e) => e.name == statusStr,
      orElse: () => CommentsStatus.initial,
    );

    final rawItems = (json['items'] as List?) ?? const [];
    final items = rawItems.map((e) {
      final m = e as Map<String, dynamic>;
      return CommentModel(
        id: (m['id'] as num).toInt(),
        postId: (m['postId'] as num).toInt(),
        name: (m['name'] as String?) ?? '',
        email: (m['email'] as String?) ?? '',
        body: (m['body'] as String?) ?? '',
      );
    }).toList();

    return CommentsState(
      status: status,
      items: items,
      errorMessage: json['errorMessage'] as String?,
    );
  }
}
