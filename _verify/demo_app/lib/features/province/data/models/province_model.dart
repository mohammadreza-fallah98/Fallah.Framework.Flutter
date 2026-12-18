import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/province.dart';

part 'province_model.freezed.dart';
part 'province_model.g.dart';

@freezed
abstract class ProvinceModel with _$ProvinceModel {
  const ProvinceModel._();

  const factory ProvinceModel({
    required int id,
    required String title,
  }) = _ProvinceModel;

  factory ProvinceModel.fromJson(Map<String, dynamic> json) =>
      _$ProvinceModelFromJson(json);

  Province toEntity() => Province(id: id, title: title);
}
