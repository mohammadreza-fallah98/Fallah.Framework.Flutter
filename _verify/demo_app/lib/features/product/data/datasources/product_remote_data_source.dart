import 'package:dio/dio.dart';
import 'package:fallah_core/fallah_core.dart';
import 'package:fallah_network/fallah_network.dart';

import 'package:demo_app/core/network/endpoints.dart';

import '../models/product_model.dart';

/// Talks to the backend and unwraps the envelope. Throws a [Failure] when the
/// envelope reports an error; Dio errors propagate and are mapped by the
/// repository.
class ProductRemoteDataSource {
  const ProductRemoteDataSource(this._dio);

  final Dio _dio;

  Future<PagedList<ProductModel>> getList(PageQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      Endpoints.products,
      queryParameters: query.toQuery(),
    );
    return ApiListResponse.fromJson(
      response.data!,
      ProductModel.fromJson,
    ).requireSuccess().toPagedList();
  }

  Future<ProductModel> getById(int id) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '${Endpoints.products}/$id',
    );
    return ApiResponse<ProductModel>.fromJson(
      response.data!,
      (json) => ProductModel.fromJson(json! as Map<String, dynamic>),
    ).requireData();
  }

  /// Returns the new record id.
  Future<int> add(ProductModel model) async {
    final response = await _dio.post<Map<String, dynamic>>(
      Endpoints.products,
      data: model.toCreateJson(),
    );
    final data = ApiResponse<Map<String, dynamic>>.fromJson(
      response.data!,
      (json) => json! as Map<String, dynamic>,
    ).requireData();
    return (data['id']! as num).toInt();
  }

  Future<void> edit(ProductModel model) async {
    final response = await _dio.put<Map<String, dynamic>>(
      '${Endpoints.products}/${model.id}',
      data: model.toUpdateJson(),
    );
    ApiResponse<Object>.fromJson(response.data!, (json) => json!).requireSuccess();
  }

  Future<void> remove(int id) async {
    final response = await _dio.delete<Map<String, dynamic>>(
      '${Endpoints.products}/$id',
    );
    ApiResponse<Object>.fromJson(response.data!, (json) => json!).requireSuccess();
  }
}
