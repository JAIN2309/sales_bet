import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'challenge_model.g.dart';

enum ChallengeStatus {
  upcoming,
  live,
  completed,
  cancelled,
}

enum ChallengeType {
  individual,
  team,
  tournament,
}

@JsonSerializable()
class ChallengeModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final ChallengeType type;
  final ChallengeStatus status;
  final List<String> participantIds;
  final String? teamAId;
  final String? teamBId;
  final String? athleteId;
  final ChallengeMetrics metrics;
  final ChallengeBetting betting;
  final DateTime startTime;
  final DateTime endTime;
  final String category;
  final List<String> tags;
  final bool isLive;
  final String? liveStreamUrl;
  final int viewersCount;
  final ChallengeResult? result;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ChallengeModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.type,
    required this.status,
    required this.participantIds,
    this.teamAId,
    this.teamBId,
    this.athleteId,
    required this.metrics,
    required this.betting,
    required this.startTime,
    required this.endTime,
    required this.category,
    required this.tags,
    required this.isLive,
    this.liveStreamUrl,
    required this.viewersCount,
    this.result,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) => _$ChallengeModelFromJson(json);
  Map<String, dynamic> toJson() => _$ChallengeModelToJson(this);

  ChallengeModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    ChallengeType? type,
    ChallengeStatus? status,
    List<String>? participantIds,
    String? teamAId,
    String? teamBId,
    String? athleteId,
    ChallengeMetrics? metrics,
    ChallengeBetting? betting,
    DateTime? startTime,
    DateTime? endTime,
    String? category,
    List<String>? tags,
    bool? isLive,
    String? liveStreamUrl,
    int? viewersCount,
    ChallengeResult? result,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ChallengeModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      type: type ?? this.type,
      status: status ?? this.status,
      participantIds: participantIds ?? this.participantIds,
      teamAId: teamAId ?? this.teamAId,
      teamBId: teamBId ?? this.teamBId,
      athleteId: athleteId ?? this.athleteId,
      metrics: metrics ?? this.metrics,
      betting: betting ?? this.betting,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      isLive: isLive ?? this.isLive,
      liveStreamUrl: liveStreamUrl ?? this.liveStreamUrl,
      viewersCount: viewersCount ?? this.viewersCount,
      result: result ?? this.result,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        imageUrl,
        type,
        status,
        participantIds,
        teamAId,
        teamBId,
        athleteId,
        metrics,
        betting,
        startTime,
        endTime,
        category,
        tags,
        isLive,
        liveStreamUrl,
        viewersCount,
        result,
        createdAt,
        updatedAt,
      ];
}

@JsonSerializable()
class ChallengeMetrics extends Equatable {
  final String targetMetric;
  final double targetValue;
  final String unit;
  final Map<String, double> currentValues;
  final double progressPercentage;

  const ChallengeMetrics({
    required this.targetMetric,
    required this.targetValue,
    required this.unit,
    required this.currentValues,
    required this.progressPercentage,
  });

  factory ChallengeMetrics.fromJson(Map<String, dynamic> json) => _$ChallengeMetricsFromJson(json);
  Map<String, dynamic> toJson() => _$ChallengeMetricsToJson(this);

  @override
  List<Object?> get props => [
        targetMetric,
        targetValue,
        unit,
        currentValues,
        progressPercentage,
      ];
}

@JsonSerializable()
class ChallengeBetting extends Equatable {
  final int totalPool;
  final int totalBets;
  final Map<String, BettingOption> options;
  final bool isActive;
  final DateTime bettingDeadline;

  const ChallengeBetting({
    required this.totalPool,
    required this.totalBets,
    required this.options,
    required this.isActive,
    required this.bettingDeadline,
  });

  factory ChallengeBetting.fromJson(Map<String, dynamic> json) => _$ChallengeBettingFromJson(json);
  Map<String, dynamic> toJson() => _$ChallengeBettingToJson(this);

  @override
  List<Object?> get props => [
        totalPool,
        totalBets,
        options,
        isActive,
        bettingDeadline,
      ];
}

@JsonSerializable()
class BettingOption extends Equatable {
  final String id;
  final String name;
  final String description;
  final double odds;
  final int totalBets;
  final int totalAmount;
  final double winProbability;

  const BettingOption({
    required this.id,
    required this.name,
    required this.description,
    required this.odds,
    required this.totalBets,
    required this.totalAmount,
    required this.winProbability,
  });

  factory BettingOption.fromJson(Map<String, dynamic> json) => _$BettingOptionFromJson(json);
  Map<String, dynamic> toJson() => _$BettingOptionToJson(this);

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        odds,
        totalBets,
        totalAmount,
        winProbability,
      ];
}

@JsonSerializable()
class ChallengeResult extends Equatable {
  final String winnerId;
  final String winnerType; // 'team' or 'athlete'
  final Map<String, double> finalMetrics;
  final String summary;
  final List<String> highlights;
  final DateTime completedAt;

  const ChallengeResult({
    required this.winnerId,
    required this.winnerType,
    required this.finalMetrics,
    required this.summary,
    required this.highlights,
    required this.completedAt,
  });

  factory ChallengeResult.fromJson(Map<String, dynamic> json) => _$ChallengeResultFromJson(json);
  Map<String, dynamic> toJson() => _$ChallengeResultToJson(this);

  @override
  List<Object?> get props => [
        winnerId,
        winnerType,
        finalMetrics,
        summary,
        highlights,
        completedAt,
      ];
}
