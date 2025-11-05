import 'package:freezed_annotation/freezed_annotation.dart';

part 'cue_card_model.freezed.dart';
part 'cue_card_model.g.dart';

@freezed
class CueCardModel with _$CueCardModel {
  const factory CueCardModel({
    @Default("") String? mainTask,
    @Default("") String? question1,
    @Default("") String? question2,
    @Default("") String? question3,
    @Default("") String? question4,
  }) = _CueCardModel;

  factory CueCardModel.fromJson(Map<String, dynamic> json) =>
      _$CueCardModelFromJson(json);
}
