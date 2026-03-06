import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockStorage extends Mock implements Storage {}

void setupMockStorage() {
  final storage = MockStorage();
  when(() => storage.write(any(), any())).thenAnswer((_) async => {});
  when(() => storage.read(any())).thenReturn(null);
  when(() => storage.clear()).thenAnswer((_) async => {});
  HydratedBloc.storage = storage;
}
