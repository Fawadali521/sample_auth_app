// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speaking_part1_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SpeakingPart1ModelImpl _$$SpeakingPart1ModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SpeakingPart1ModelImpl(
      id: (json['id'] as num?)?.toInt(),
      text: json['text'] as String?,
      role: json['role'] as String?,
      waveData: (json['waveData'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      path: json['path'] as String? ?? "",
    );

Map<String, dynamic> _$$SpeakingPart1ModelImplToJson(
        _$SpeakingPart1ModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'role': instance.role,
      'waveData': instance.waveData,
      'path': instance.path,
    };
