import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:comments_app/app/feature/comment_screen/data/repositories/comments_repository_impl.dart';

class MockHttpClient extends Mock implements HttpClient {}
class MockHttpClientRequest extends Mock implements HttpClientRequest {
  @override
  final HttpHeaders headers = MockHttpHeaders();
}
class MockHttpClientResponse extends Mock implements HttpClientResponse {}
class MockHttpHeaders extends Mock implements HttpHeaders {}

class TestHttpOverrides extends HttpOverrides {
  final HttpClient client;
  TestHttpOverrides(this.client);

  @override
  HttpClient createHttpClient(SecurityContext? context) => client;
}

void main() {
  late CommentsRepositoryImpl repository;
  late MockHttpClient mockHttpClient;
  late MockHttpClientRequest mockRequest;
  late MockHttpClientResponse mockResponse;

  setUpAll(() {
    registerFallbackValue(Uri());
    registerFallbackValue((List<int> bytes) {});
    registerFallbackValue((Object e, StackTrace s) {});
    registerFallbackValue(() {});
    registerFallbackValue(Stream<List<int>>.fromIterable([]));
  });

  setUp(() {
    mockHttpClient = MockHttpClient();
    mockRequest = MockHttpClientRequest();
    mockResponse = MockHttpClientResponse();
    repository = CommentsRepositoryImpl();
    HttpOverrides.global = TestHttpOverrides(mockHttpClient);
  });

  tearDown(() {
    HttpOverrides.global = null;
  });

  test('getComments returns list of comments on 200', () async {
    final jsonResponse = jsonEncode([
      {'postId': 1, 'id': 1, 'name': 'test', 'email': 'test@test.com', 'body': 'body'}
    ]);

    when(() => mockHttpClient.getUrl(any())).thenAnswer((_) async => mockRequest);
    when(() => mockHttpClient.openUrl(any(), any())).thenAnswer((_) async => mockRequest);
    when(() => mockRequest.addStream(any())).thenAnswer((_) async => {});
    when(() => mockRequest.close()).thenAnswer((_) async => mockResponse);
    when(() => mockResponse.statusCode).thenReturn(200);
    when(() => mockResponse.reasonPhrase).thenReturn('OK');
    when(() => mockResponse.contentLength).thenReturn(jsonResponse.length);
    when(() => mockResponse.isRedirect).thenReturn(false);
    when(() => mockResponse.persistentConnection).thenReturn(false);
    when(() => mockResponse.redirects).thenReturn([]);
    when(() => mockResponse.headers).thenReturn(MockHttpHeaders());
    
    final bodyStream = Stream.fromIterable([utf8.encode(jsonResponse)]);
    when(() => mockResponse.listen(
      any(),
      onError: any(named: 'onError'),
      onDone: any(named: 'onDone'),
      cancelOnError: any(named: 'cancelOnError'),
    )).thenAnswer((invocation) {
      final onData = invocation.positionalArguments[0] as void Function(List<int>);
      final onDone = invocation.namedArguments[#onDone] as void Function()?;
      final onError = invocation.namedArguments[#onError] as Function?;
      final cancelOnError = invocation.namedArguments[#cancelOnError] as bool?;
      
      return bodyStream.listen(
        onData,
        onDone: onDone,
        onError: onError,
        cancelOnError: cancelOnError,
      );
    });

    final result = await repository.getComments();
    expect(result.length, 1);
    expect(result[0].name, 'test');
  });
}
