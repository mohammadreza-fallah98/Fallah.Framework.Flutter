import 'package:fallah_core/fallah_core.dart';

import '../entities/province.dart';

abstract interface class ProvinceRepository {
  Future<Result<PagedList<Province>>> getList(PageQuery query);
  Future<Result<Province>> getById(int id);
}
