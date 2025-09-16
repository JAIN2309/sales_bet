import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'athlete_model.g.dart';

@JsonSerializable()
class AthleteModel extends Equatable {
  final String id;
  final String name;
  final String bio;
  final String profileImageUrl;
  final String bannerUrl;
  final String sport;
  final String position;
  final String? teamId;
  final AthleteStats stats;
  final List<String> achievements;
  final bool isVerified;
  final bool isLive;
  final String? liveStreamUrl;
  final int followersCount;
  final DateTime createdAt;
  final DateTime lastActive;
  final SocialLinks socialLinks;

  const AthleteModel({
    required this.id,
    required this.name,
    required this.bio,
    required this.profileImageUrl,
    required this.bannerUrl,
    required this.sport,
    required this.position,
    this.teamId,
    required this.stats,
    required this.achievements,
    required this.isVerified,
    required this.isLive,
    this.liveStreamUrl,
    required this.followersCount,
    required this.createdAt,
    required this.lastActive,
    required this.socialLinks,
  });

  factory AthleteModel.fromJson(Map<String, dynamic> json) => _$AthleteModelFromJson(json);
  Map<String, dynamic> toJson() => _$AthleteModelToJson(this);

  AthleteModel copyWith({
    String? id,
    String? name,
    String? bio,
    String? profileImageUrl,
    String? bannerUrl,
    String? sport,
    String? position,
    String? teamId,
    AthleteStats? stats,
    List<String>? achievements,
    bool? isVerified,
    bool? isLive,
    String? liveStreamUrl,
    int? followersCount,
    DateTime? createdAt,
    DateTime? lastActive,
    SocialLinks? socialLinks,
  }) {
    return AthleteModel(
      id: id ?? this.id,
      name: name ?? this.name,
      bio: bio ?? this.bio,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      sport: sport ?? this.sport,
      position: position ?? this.position,
      teamId: teamId ?? this.teamId,
      stats: stats ?? this.stats,
      achievements: achievements ?? this.achievements,
      isVerified: isVerified ?? this.isVerified,
      isLive: isLive ?? this.isLive,
      liveStreamUrl: liveStreamUrl ?? this.liveStreamUrl,
      followersCount: followersCount ?? this.followersCount,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
      socialLinks: socialLinks ?? this.socialLinks,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        bio,
        profileImageUrl,
        bannerUrl,
        sport,
        position,
        teamId,
        stats,
        achievements,
        isVerified,
        isLive,
        liveStreamUrl,
        followersCount,
        createdAt,
        lastActive,
        socialLinks,
      ];
}

@JsonSerializable()
class AthleteStats extends Equatable {
  final int totalChallenges;
  final int completedChallenges;
  final int wonChallenges;
  final int totalEarnings;
  final double winRate;
  final double averageRating;
  final int totalFollowers;
  final int rankPosition;
  final Map<String, dynamic> performanceMetrics;

  const AthleteStats({
    required this.totalChallenges,
    required this.completedChallenges,
    required this.wonChallenges,
    required this.totalEarnings,
    required this.winRate,
    required this.averageRating,
    required this.totalFollowers,
    required this.rankPosition,
    required this.performanceMetrics,
  });

  factory AthleteStats.fromJson(Map<String, dynamic> json) => _$AthleteStatsFromJson(json);
  Map<String, dynamic> toJson() => _$AthleteStatsToJson(this);

  AthleteStats copyWith({
    int? totalChallenges,
    int? completedChallenges,
    int? wonChallenges,
    int? totalEarnings,
    double? winRate,
    double? averageRating,
    int? totalFollowers,
    int? rankPosition,
    Map<String, dynamic>? performanceMetrics,
  }) {
    return AthleteStats(
      totalChallenges: totalChallenges ?? this.totalChallenges,
      completedChallenges: completedChallenges ?? this.completedChallenges,
      wonChallenges: wonChallenges ?? this.wonChallenges,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      winRate: winRate ?? this.winRate,
      averageRating: averageRating ?? this.averageRating,
      totalFollowers: totalFollowers ?? this.totalFollowers,
      rankPosition: rankPosition ?? this.rankPosition,
      performanceMetrics: performanceMetrics ?? this.performanceMetrics,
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
        performanceMetrics,
      ];
}

@JsonSerializable()
class SocialLinks extends Equatable {
  final String? twitter;
  final String? instagram;
  final String? youtube;
  final String? tiktok;
  final String? website;

  const SocialLinks({
    this.twitter,
    this.instagram,
    this.youtube,
    this.tiktok,
    this.website,
  });

  factory SocialLinks.fromJson(Map<String, dynamic> json) => _$SocialLinksFromJson(json);
  Map<String, dynamic> toJson() => _$SocialLinksToJson(this);

  SocialLinks copyWith({
    String? twitter,
    String? instagram,
    String? youtube,
    String? tiktok,
    String? website,
  }) {
    return SocialLinks(
      twitter: twitter ?? this.twitter,
      instagram: instagram ?? this.instagram,
      youtube: youtube ?? this.youtube,
      tiktok: tiktok ?? this.tiktok,
      website: website ?? this.website,
    );
  }

  @override
  List<Object?> get props => [
        twitter,
        instagram,
        youtube,
        tiktok,
        website,
      ];
}
