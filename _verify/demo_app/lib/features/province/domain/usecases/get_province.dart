import 'package:fallah_core/fallah_core.dart';

import '../entities/province.dart';
import '../repositories/province_repository.dart';

class GetProvince {
  const GetProvince(this._repository);

  final ProvinceRepository _repository;

  Future<Result<Province>> call(int id) => _repository.getById(id);
}
