import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'team_model.g.dart';

@JsonSerializable()
class TeamModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final String logoUrl;
  final String bannerUrl;
  final String category;
  final List<String> members;
  final TeamStats stats;
  final List<String> achievements;
  final bool isVerified;
  final bool isLive;
  final String? liveStreamUrl;
  final int followersCount;
  final DateTime createdAt;
  final DateTime lastActive;

  const TeamModel({
    required this.id,
    required this.name,
    required this.description,
    required this.logoUrl,
    required this.bannerUrl,
    required this.category,
    required this.members,
    required this.stats,
    required this.achievements,
    required this.isVerified,
    required this.isLive,
    this.liveStreamUrl,
    required this.followersCount,
    required this.createdAt,
    required this.lastActive,
  });

  factory TeamModel.fromJson(Map<String, dynamic> json) => _$TeamModelFromJson(json);
  Map<String, dynamic> toJson() => _$TeamModelToJson(this);

  TeamModel copyWith({
    String? id,
    String? name,
    String? description,
    String? logoUrl,
    String? bannerUrl,
    String? category,
    List<String>? members,
    TeamStats? stats,
    List<String>? achievements,
    bool? isVerified,
    bool? isLive,
    String? liveStreamUrl,
    int? followersCount,
    DateTime? createdAt,
    DateTime? lastActive,
  }) {
    return TeamModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      category: category ?? this.category,
      members: members ?? this.members,
      stats: stats ?? this.stats,
      achievements: achievements ?? this.achievements,
      isVerified: isVerified ?? this.isVerified,
      isLive: isLive ?? this.isLive,
      liveStreamUrl: liveStreamUrl ?? this.liveStreamUrl,
      followersCount: followersCount ?? this.followersCount,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        logoUrl,
        bannerUrl,
        category,
        members,
        stats,
        achievements,
        isVerified,
        isLive,
        liveStreamUrl,
        followersCount,
        createdAt,
        lastActive,
      ];
}

@JsonSerializable()
class TeamStats extends Equatable {
  final int totalChallenges;
  final int completedChallenges;
  final int wonChallenges;
  final int totalEarnings;
  final double winRate;
  final double averageRating;
  final int totalFollowers;
  final int rankPosition;

  const TeamStats({
    required this.totalChallenges,
    required this.completedChallenges,
    required this.wonChallenges,
    required this.totalEarnings,
    required this.winRate,
    required this.averageRating,
    required this.totalFollowers,
    required this.rankPosition,
  });

  factory TeamStats.fromJson(Map<String, dynamic> json) => _$TeamStatsFromJson(json);
  Map<String, dynamic> toJson() => _$TeamStatsToJson(this);

  TeamStats copyWith({
    int? totalChallenges,
    int? completedChallenges,
    int? wonChallenges,
    int? totalEarnings,
    double? winRate,
    double? averageRating,
    int? totalFollowers,
    int? rankPosition,
  }) {
    return TeamStats(
      totalChallenges: totalChallenges ?? this.totalChallenges,
      completedChallenges: completedChallenges ?? this.completedChallenges,
      wonChallenges: wonChallenges ?? this.wonChallenges,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      winRate: winRate ?? this.winRate,
      averageRating: averageRating ?? this.averageRating,
      totalFollowers: totalFollowers ?? this.totalFollowers,
      rankPosition: rankPosition ?? this.rankPosition,
    );
  }

  @override
  List<Object?> get props => [
        totalChallenges,
        completedChallenges,
        wonChallenges,
        totalEarnings,
        winRate,
        averageRating,
        totalFollowers,
        rankPosition,
      ];
}
