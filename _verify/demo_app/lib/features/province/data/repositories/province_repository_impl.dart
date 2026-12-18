import 'package:fallah_core/fallah_core.dart';
import 'package:fallah_network/fallah_network.dart';

import '../../domain/entities/province.dart';
import '../../domain/repositories/province_repository.dart';
import '../datasources/province_remote_data_source.dart';

class ProvinceRepositoryImpl implements ProvinceRepository {
  const ProvinceRepositoryImpl(this._remote);

  final ProvinceRemoteDataSource _remote;

  @override
  Future<Result<PagedList<Province>>> getList(PageQuery query) => apiCall(
        () async => (await _remote.getList(query)).map((m) => m.toEntity()),
      );

  @override
  Future<Result<Province>> getById(int id) =>
      apiCall(() async => (await _remote.getById(id)).toEntity());
}
