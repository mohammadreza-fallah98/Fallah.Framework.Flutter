import 'package:dio/dio.dart';
import 'package:fallah_core/fallah_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:demo_app/features/province/data/datasources/province_remote_data_source.dart';
import 'package:demo_app/features/province/data/models/province_model.dart';
import 'package:demo_app/features/province/data/repositories/province_repository_impl.dart';

class _MockRemote extends Mock implements ProvinceRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late ProvinceRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(const PageQuery()));

  setUp(() {
    remote = _MockRemote();
    repository = ProvinceRepositoryImpl(remote);
  });

  test('getList maps models to entities', () async {
    when(() => remote.getList(any())).thenAnswer(
      (_) async => const PagedList(
        items: [ProvinceModel(id: 1, title: 'a')],
        totalCount: 1,
        page: 1,
        pageSize: 20,
      ),
    );

    final result = await repository.getList(const PageQuery());

    expect(result.valueOrNull!.items.single.title, 'a');
  });

  test('getById maps a 404 to NotFoundFailure', () async {
    final options = RequestOptions(path: '/x');
    when(() => remote.getById(any())).thenThrow(
      DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response(requestOptions: options, statusCode: 404),
      ),
    );

    final result = await repository.getById(1);

    expect(result.failureOrNull, isA<NotFoundFailure>());
  });
}
