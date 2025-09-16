// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'athlete_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AthleteModel _$AthleteModelFromJson(Map<String, dynamic> json) => AthleteModel(
      id: json['id'] as String,
      name: json['name'] as String,
      bio: json['bio'] as String,
      profileImageUrl: json['profileImageUrl'] as String,
      bannerUrl: json['bannerUrl'] as String,
      sport: json['sport'] as String,
      position: json['position'] as String,
      teamId: json['teamId'] as String?,
      stats: AthleteStats.fromJson(json['stats'] as Map<String, dynamic>),
      achievements: (json['achievements'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      isVerified: json['isVerified'] as bool,
      isLive: json['isLive'] as bool,
      liveStreamUrl: json['liveStreamUrl'] as String?,
      followersCount: (json['followersCount'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastActive: DateTime.parse(json['lastActive'] as String),
      socialLinks:
          SocialLinks.fromJson(json['socialLinks'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AthleteModelToJson(AthleteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'bio': instance.bio,
      'profileImageUrl': instance.profileImageUrl,
      'bannerUrl': instance.bannerUrl,
      'sport': instance.sport,
      'position': instance.position,
      'teamId': instance.teamId,
      'stats': instance.stats,
      'achievements': instance.achievements,
      'isVerified': instance.isVerified,
      'isLive': instance.isLive,
      'liveStreamUrl': instance.liveStreamUrl,
      'followersCount': instance.followersCount,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastActive': instance.lastActive.toIso8601String(),
      'socialLinks': instance.socialLinks,
    };

AthleteStats _$AthleteStatsFromJson(Map<String, dynamic> json) => AthleteStats(
      totalChallenges: (json['totalChallenges'] as num).toInt(),
      completedChallenges: (json['completedChallenges'] as num).toInt(),
      wonChallenges: (json['wonChallenges'] as num).toInt(),
      totalEarnings: (json['totalEarnings'] as num).toInt(),
      winRate: (json['winRate'] as num).toDouble(),
      averageRating: (json['averageRating'] as num).toDouble(),
      totalFollowers: (json['totalFollowers'] as num).toInt(),
      rankPosition: (json['rankPosition'] as num).toInt(),
      performanceMetrics: json['performanceMetrics'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$AthleteStatsToJson(AthleteStats instance) =>
    <String, dynamic>{
      'totalChallenges': instance.totalChallenges,
      'completedChallenges': instance.completedChallenges,
      'wonChallenges': instance.wonChallenges,
      'totalEarnings': instance.totalEarnings,
      'winRate': instance.winRate,
      'averageRating': instance.averageRating,
      'totalFollowers': instance.totalFollowers,
      'rankPosition': instance.rankPosition,
      'performanceMetrics': instance.performanceMetrics,
    };

SocialLinks _$SocialLinksFromJson(Map<String, dynamic> json) => SocialLinks(
      twitter: json['twitter'] as String?,
      instagram: json['instagram'] as String?,
      youtube: json['youtube'] as String?,
      tiktok: json['tiktok'] as String?,
      website: json['website'] as String?,
    );

Map<String, dynamic> _$SocialLinksToJson(SocialLinks instance) =>
    <String, dynamic>{
      'twitter': instance.twitter,
      'instagram': instance.instagram,
      'youtube': instance.youtube,
      'tiktok': instance.tiktok,
      'website': instance.website,
    };
