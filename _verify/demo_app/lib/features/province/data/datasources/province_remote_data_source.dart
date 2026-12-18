import 'package:dio/dio.dart';
import 'package:fallah_core/fallah_core.dart';
import 'package:fallah_network/fallah_network.dart';

import 'package:demo_app/core/network/endpoints.dart';

import '../models/province_model.dart';

/// Talks to the backend and unwraps the envelope. Throws a [Failure] when the
/// envelope reports an error; Dio errors propagate and are mapped by the
/// repository.
class ProvinceRemoteDataSource {
  const ProvinceRemoteDataSource(this._dio);

  final Dio _dio;

  Future<PagedList<ProvinceModel>> getList(PageQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      Endpoints.provinces,
      queryParameters: query.toQuery(),
    );
    return ApiListResponse.fromJson(
      response.data!,
      ProvinceModel.fromJson,
    ).requireSuccess().toPagedList();
  }

  Future<ProvinceModel> getById(int id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.provinces}/$id',
    );
    return ApiResponse<ProvinceModel>.fromJson(
      response.data!,
      (json) => ProvinceModel.fromJson(json! as Map<String, dynamic>),
    ).requireData();
  }
}
