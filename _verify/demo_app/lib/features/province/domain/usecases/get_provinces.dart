import 'package:fallah_core/fallah_core.dart';

import '../entities/province.dart';
import '../repositories/province_repository.dart';

class GetProvinces {
  const GetProvinces(this._repository);

  final ProvinceRepository _repository;

  Future<Result<PagedList<Province>>> call(PageQuery query) =>
      _repository.getList(query);
}
