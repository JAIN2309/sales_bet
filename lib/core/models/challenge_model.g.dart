// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChallengeModel _$ChallengeModelFromJson(Map<String, dynamic> json) =>
    ChallengeModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      type: $enumDecode(_$ChallengeTypeEnumMap, json['type']),
      status: $enumDecode(_$ChallengeStatusEnumMap, json['status']),
      participantIds: (json['participantIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      teamAId: json['teamAId'] as String?,
      teamBId: json['teamBId'] as String?,
      athleteId: json['athleteId'] as String?,
      metrics:
          ChallengeMetrics.fromJson(json['metrics'] as Map<String, dynamic>),
      betting:
          ChallengeBetting.fromJson(json['betting'] as Map<String, dynamic>),
      startTime: DateTime.parse(json['startTime'] as String),
      endTime: DateTime.parse(json['endTime'] as String),
      category: json['category'] as String,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      isLive: json['isLive'] as bool,
      liveStreamUrl: json['liveStreamUrl'] as String?,
      viewersCount: (json['viewersCount'] as num).toInt(),
      result: json['result'] == null
          ? null
          : ChallengeResult.fromJson(json['result'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$ChallengeModelToJson(ChallengeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'type': _$ChallengeTypeEnumMap[instance.type]!,
      'status': _$ChallengeStatusEnumMap[instance.status]!,
      'participantIds': instance.participantIds,
      'teamAId': instance.teamAId,
      'teamBId': instance.teamBId,
      'athleteId': instance.athleteId,
      'metrics': instance.metrics,
      'betting': instance.betting,
      'startTime': instance.startTime.toIso8601String(),
      'endTime': instance.endTime.toIso8601String(),
      'category': instance.category,
      'tags': instance.tags,
      'isLive': instance.isLive,
      'liveStreamUrl': instance.liveStreamUrl,
      'viewersCount': instance.viewersCount,
      'result': instance.result,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };

const _$ChallengeTypeEnumMap = {
  ChallengeType.individual: 'individual',
  ChallengeType.team: 'team',
  ChallengeType.tournament: 'tournament',
};

const _$ChallengeStatusEnumMap = {
  ChallengeStatus.upcoming: 'upcoming',
  ChallengeStatus.live: 'live',
  ChallengeStatus.completed: 'completed',
  ChallengeStatus.cancelled: 'cancelled',
};

ChallengeMetrics _$ChallengeMetricsFromJson(Map<String, dynamic> json) =>
    ChallengeMetrics(
      targetMetric: json['targetMetric'] as String,
      targetValue: (json['targetValue'] as num).toDouble(),
      unit: json['unit'] as String,
      currentValues: (json['currentValues'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      progressPercentage: (json['progressPercentage'] as num).toDouble(),
    );

Map<String, dynamic> _$ChallengeMetricsToJson(ChallengeMetrics instance) =>
    <String, dynamic>{
      'targetMetric': instance.targetMetric,
      'targetValue': instance.targetValue,
      'unit': instance.unit,
      'currentValues': instance.currentValues,
      'progressPercentage': instance.progressPercentage,
    };

ChallengeBetting _$ChallengeBettingFromJson(Map<String, dynamic> json) =>
    ChallengeBetting(
      totalPool: (json['totalPool'] as num).toInt(),
      totalBets: (json['totalBets'] as num).toInt(),
      options: (json['options'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, BettingOption.fromJson(e as Map<String, dynamic>)),
      ),
      isActive: json['isActive'] as bool,
      bettingDeadline: DateTime.parse(json['bettingDeadline'] as String),
    );

Map<String, dynamic> _$ChallengeBettingToJson(ChallengeBetting instance) =>
    <String, dynamic>{
      'totalPool': instance.totalPool,
      'totalBets': instance.totalBets,
      'options': instance.options,
      'isActive': instance.isActive,
      'bettingDeadline': instance.bettingDeadline.toIso8601String(),
    };

BettingOption _$BettingOptionFromJson(Map<String, dynamic> json) =>
    BettingOption(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      odds: (json['odds'] as num).toDouble(),
      totalBets: (json['totalBets'] as num).toInt(),
      totalAmount: (json['totalAmount'] as num).toInt(),
      winProbability: (json['winProbability'] as num).toDouble(),
    );

Map<String, dynamic> _$BettingOptionToJson(BettingOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'odds': instance.odds,
      'totalBets': instance.totalBets,
      'totalAmount': instance.totalAmount,
      'winProbability': instance.winProbability,
    };

ChallengeResult _$ChallengeResultFromJson(Map<String, dynamic> json) =>
    ChallengeResult(
      winnerId: json['winnerId'] as String,
      winnerType: json['winnerType'] as String,
      finalMetrics: (json['finalMetrics'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      summary: json['summary'] as String,
      highlights: (json['highlights'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      completedAt: DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$ChallengeResultToJson(ChallengeResult instance) =>
    <String, dynamic>{
      'winnerId': instance.winnerId,
      'winnerType': instance.winnerType,
      'finalMetrics': instance.finalMetrics,
      'summary': instance.summary,
      'highlights': instance.highlights,
      'completedAt': instance.completedAt.toIso8601String(),
    };
