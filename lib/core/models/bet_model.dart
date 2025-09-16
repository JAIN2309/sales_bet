import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'bet_model.g.dart';

enum BetStatus {
  pending,
  active,
  won,
  lost,
  cancelled,
  refunded,
}

enum BetType {
  winner,
  overUnder,
  handicap,
  custom,
}

@JsonSerializable()
class BetModel extends Equatable {
  final String id;
  final String userId;
  final String challengeId;
  final String optionId;
  final BetType type;
  final BetStatus status;
  final int amount;
  final double odds;
  final int potentialWinnings;
  final int actualWinnings;
  final String prediction;
  final DateTime placedAt;
  final DateTime? settledAt;
  final BetMetadata metadata;

  const BetModel({
    required this.id,
    required this.userId,
    required this.challengeId,
    required this.optionId,
    required this.type,
    required this.status,
    required this.amount,
    required this.odds,
    required this.potentialWinnings,
    required this.actualWinnings,
    required this.prediction,
    required this.placedAt,
    this.settledAt,
    required this.metadata,
  });

  factory BetModel.fromJson(Map<String, dynamic> json) => _$BetModelFromJson(json);
  Map<String, dynamic> toJson() => _$BetModelToJson(this);

  BetModel copyWith({
    String? id,
    String? userId,
    String? challengeId,
    String? optionId,
    BetType? type,
    BetStatus? status,
    int? amount,
    double? odds,
    int? potentialWinnings,
    int? actualWinnings,
    String? prediction,
    DateTime? placedAt,
    DateTime? settledAt,
    BetMetadata? metadata,
  }) {
    return BetModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      challengeId: challengeId ?? this.challengeId,
      optionId: optionId ?? this.optionId,
      type: type ?? this.type,
      status: status ?? this.status,
      amount: amount ?? this.amount,
      odds: odds ?? this.odds,
      potentialWinnings: potentialWinnings ?? this.potentialWinnings,
      actualWinnings: actualWinnings ?? this.actualWinnings,
      prediction: prediction ?? this.prediction,
      placedAt: placedAt ?? this.placedAt,
      settledAt: settledAt ?? this.settledAt,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isNoLoss => metadata.isNoLoss;
  bool get isActive => status == BetStatus.active || status == BetStatus.pending;
  bool get isSettled => status == BetStatus.won || status == BetStatus.lost;

  @override
  List<Object?> get props => [
        id,
        userId,
        challengeId,
        optionId,
        type,
        status,
        amount,
        odds,
        potentialWinnings,
        actualWinnings,
        prediction,
        placedAt,
        settledAt,
        metadata,
      ];
}

@JsonSerializable()
class BetMetadata extends Equatable {
  final bool isNoLoss;
  final String source; // 'app', 'web', 'api'
  final Map<String, dynamic> additionalData;
  final List<String> tags;

  const BetMetadata({
    required this.isNoLoss,
    required this.source,
    required this.additionalData,
    required this.tags,
  });

  factory BetMetadata.fromJson(Map<String, dynamic> json) => _$BetMetadataFromJson(json);
  Map<String, dynamic> toJson() => _$BetMetadataToJson(this);

  factory BetMetadata.defaultMetadata({bool isNoLoss = true}) {
    return BetMetadata(
      isNoLoss: isNoLoss,
      source: 'app',
      additionalData: {},
      tags: [],
    );
  }

  @override
  List<Object?> get props => [
        isNoLoss,
        source,
        additionalData,
        tags,
      ];
}

@JsonSerializable()
class BetHistory extends Equatable {
  final String userId;
  final List<BetModel> bets;
  final BetStatistics statistics;
  final DateTime lastUpdated;

  const BetHistory({
    required this.userId,
    required this.bets,
    required this.statistics,
    required this.lastUpdated,
  });

  factory BetHistory.fromJson(Map<String, dynamic> json) => _$BetHistoryFromJson(json);
  Map<String, dynamic> toJson() => _$BetHistoryToJson(this);

  @override
  List<Object?> get props => [
        userId,
        bets,
        statistics,
        lastUpdated,
      ];
}

@JsonSerializable()
class BetStatistics extends Equatable {
  final int totalBets;
  final int wonBets;
  final int lostBets;
  final int pendingBets;
  final double winRate;
  final int totalStaked;
  final int totalWinnings;
  final int netProfit;
  final double averageOdds;
  final int longestWinStreak;
  final int currentStreak;

  const BetStatistics({
    required this.totalBets,
    required this.wonBets,
    required this.lostBets,
    required this.pendingBets,
    required this.winRate,
    required this.totalStaked,
    required this.totalWinnings,
    required this.netProfit,
    required this.averageOdds,
    required this.longestWinStreak,
    required this.currentStreak,
  });

  factory BetStatistics.fromJson(Map<String, dynamic> json) => _$BetStatisticsFromJson(json);
  Map<String, dynamic> toJson() => _$BetStatisticsToJson(this);

  factory BetStatistics.empty() {
    return const BetStatistics(
      totalBets: 0,
      wonBets: 0,
      lostBets: 0,
      pendingBets: 0,
      winRate: 0.0,
      totalStaked: 0,
      totalWinnings: 0,
      netProfit: 0,
      averageOdds: 0.0,
      longestWinStreak: 0,
      currentStreak: 0,
    );
  }

  @override
  List<Object?> get props => [
        totalBets,
        wonBets,
        lostBets,
        pendingBets,
        winRate,
        totalStaked,
        totalWinnings,
        netProfit,
        averageOdds,
        longestWinStreak,
        currentStreak,
      ];
}
