import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';

@freezed
abstract class Product with _$Product {
  const factory Product({
    required int id,
    required String title,
    String? createdByName,
    DateTime? createdAt,

    /// Optimistic-concurrency token; sent back unchanged on edit (409 on
    /// conflict). Opaque to the client.
    Object? rowVersion,
  }) = _Product;
}
