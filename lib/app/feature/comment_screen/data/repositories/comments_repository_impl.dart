import 'dart:convert';

import 'package:comments_app/app/core/constants.dart';
import 'package:comments_app/app/feature/comment_screen/data/models/comment_model.dart';
import 'package:comments_app/app/feature/comment_screen/domain/repositories/comment_repository.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CommentsRepositoryImpl extends CommentsRepository {
  @override
  Future<List<CommentModel>> getComments() async {
    final url = Uri.parse('${ApiURL.kBaseUrl}/comments');
    try {
      debugPrint('Request URL: $url');
      final response = await http.get(url, headers: {'Accept': 'application/json'});
      debugPrint('Status code: ${response.statusCode}');
      debugPrint('Response body: ${response.body}');
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);

        final comments = jsonList
            .map((item) => CommentModel.fromJson(item as Map<String, dynamic>))
            .toList();

        debugPrint("Comments count: ${comments.length}");
        return comments;
      } else {
        throw Exception("Failed to load comments. Status code: ${response.statusCode}");
      }
    } catch (e) {
      debugPrint("Something went wrong : ${e.toString()}");
      rethrow;
    }
  }
}
