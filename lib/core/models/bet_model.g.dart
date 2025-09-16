// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bet_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BetModel _$BetModelFromJson(Map<String, dynamic> json) => BetModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      challengeId: json['challengeId'] as String,
      optionId: json['optionId'] as String,
      type: $enumDecode(_$BetTypeEnumMap, json['type']),
      status: $enumDecode(_$BetStatusEnumMap, json['status']),
      amount: (json['amount'] as num).toInt(),
      odds: (json['odds'] as num).toDouble(),
      potentialWinnings: (json['potentialWinnings'] as num).toInt(),
      actualWinnings: (json['actualWinnings'] as num).toInt(),
      prediction: json['prediction'] as String,
      placedAt: DateTime.parse(json['placedAt'] as String),
      settledAt: json['settledAt'] == null
          ? null
          : DateTime.parse(json['settledAt'] as String),
      metadata: BetMetadata.fromJson(json['metadata'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BetModelToJson(BetModel instance) => <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'challengeId': instance.challengeId,
      'optionId': instance.optionId,
      'type': _$BetTypeEnumMap[instance.type]!,
      'status': _$BetStatusEnumMap[instance.status]!,
      'amount': instance.amount,
      'odds': instance.odds,
      'potentialWinnings': instance.potentialWinnings,
      'actualWinnings': instance.actualWinnings,
      'prediction': instance.prediction,
      'placedAt': instance.placedAt.toIso8601String(),
      'settledAt': instance.settledAt?.toIso8601String(),
      'metadata': instance.metadata,
    };

const _$BetTypeEnumMap = {
  BetType.winner: 'winner',
  BetType.overUnder: 'overUnder',
  BetType.handicap: 'handicap',
  BetType.custom: 'custom',
};

const _$BetStatusEnumMap = {
  BetStatus.pending: 'pending',
  BetStatus.active: 'active',
  BetStatus.won: 'won',
  BetStatus.lost: 'lost',
  BetStatus.cancelled: 'cancelled',
  BetStatus.refunded: 'refunded',
};

BetMetadata _$BetMetadataFromJson(Map<String, dynamic> json) => BetMetadata(
      isNoLoss: json['isNoLoss'] as bool,
      source: json['source'] as String,
      additionalData: json['additionalData'] as Map<String, dynamic>,
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$BetMetadataToJson(BetMetadata instance) =>
    <String, dynamic>{
      'isNoLoss': instance.isNoLoss,
      'source': instance.source,
      'additionalData': instance.additionalData,
      'tags': instance.tags,
    };

BetHistory _$BetHistoryFromJson(Map<String, dynamic> json) => BetHistory(
      userId: json['userId'] as String,
      bets: (json['bets'] as List<dynamic>)
          .map((e) => BetModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      statistics:
          BetStatistics.fromJson(json['statistics'] as Map<String, dynamic>),
      lastUpdated: DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$BetHistoryToJson(BetHistory instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'bets': instance.bets,
      'statistics': instance.statistics,
      'lastUpdated': instance.lastUpdated.toIso8601String(),
    };

BetStatistics _$BetStatisticsFromJson(Map<String, dynamic> json) =>
    BetStatistics(
      totalBets: (json['totalBets'] as num).toInt(),
      wonBets: (json['wonBets'] as num).toInt(),
      lostBets: (json['lostBets'] as num).toInt(),
      pendingBets: (json['pendingBets'] as num).toInt(),
      winRate: (json['winRate'] as num).toDouble(),
      totalStaked: (json['totalStaked'] as num).toInt(),
      totalWinnings: (json['totalWinnings'] as num).toInt(),
      netProfit: (json['netProfit'] as num).toInt(),
      averageOdds: (json['averageOdds'] as num).toDouble(),
      longestWinStreak: (json['longestWinStreak'] as num).toInt(),
      currentStreak: (json['currentStreak'] as num).toInt(),
    );

Map<String, dynamic> _$BetStatisticsToJson(BetStatistics instance) =>
    <String, dynamic>{
      'totalBets': instance.totalBets,
      'wonBets': instance.wonBets,
      'lostBets': instance.lostBets,
      'pendingBets': instance.pendingBets,
      'winRate': instance.winRate,
      'totalStaked': instance.totalStaked,
      'totalWinnings': instance.totalWinnings,
      'netProfit': instance.netProfit,
      'averageOdds': instance.averageOdds,
      'longestWinStreak': instance.longestWinStreak,
      'currentStreak': instance.currentStreak,
    };
