import 'package:comments_app/app/feature/comment_screen/data/models/comment_model.dart';
import 'package:flutter/material.dart';

class CommentTile extends StatelessWidget {
  final CommentModel comment;
  const CommentTile({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(comment.name ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(comment.body ?? '', maxLines: 2, overflow: TextOverflow.ellipsis),
      leading: CircleAvatar(child: Text('${comment.id}')),
      trailing: Text(comment.email ?? '', maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }
}
