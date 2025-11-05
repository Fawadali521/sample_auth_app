import 'package:freezed_annotation/freezed_annotation.dart';

part 'speaking_part1_model.freezed.dart';
part 'speaking_part1_model.g.dart';

@freezed
class SpeakingPart1Model with _$SpeakingPart1Model {
  const factory SpeakingPart1Model({
    int? id,
    String? text,
    String? role,
    List<double>? waveData,
    @Default("") String? path,
  }) = _SpeakingPart1Model;

  factory SpeakingPart1Model.fromJson(Map<String, dynamic> json) =>
      _$SpeakingPart1ModelFromJson(json);
}
