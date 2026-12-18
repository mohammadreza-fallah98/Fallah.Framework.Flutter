import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
abstract class ProductModel with _$ProductModel {
  const ProductModel._();

  const factory ProductModel({
    required int id,
    required String title,
    String? createdByName,
    DateTime? createdAt,
    Object? rowVersion,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  factory ProductModel.fromEntity(Product entity) =>
      ProductModel(
        id: entity.id,
        title: entity.title,
        createdByName: entity.createdByName,
        createdAt: entity.createdAt,
        rowVersion: entity.rowVersion,
      );

  Product toEntity() => Product(
        id: id,
        title: title,
        createdByName: createdByName,
        createdAt: createdAt,
        rowVersion: rowVersion,
      );

  /// Request body of create: only fields the client may send. Server-owned
  /// fields (createdBy, createdAt, ...) are never in the DTO.
  Map<String, dynamic> toCreateJson() => {'title': title};

  /// Request body of edit: includes the id and `rowVersion` for concurrency.
  Map<String, dynamic> toUpdateJson() => {
        'id': id,
        'title': title,
        if (rowVersion != null) 'rowVersion': rowVersion,
      };
}
