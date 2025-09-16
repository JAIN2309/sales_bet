// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TeamModel _$TeamModelFromJson(Map<String, dynamic> json) => TeamModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      logoUrl: json['logoUrl'] as String,
      bannerUrl: json['bannerUrl'] as String,
      category: json['category'] as String,
      members:
          (json['members'] as List<dynamic>).map((e) => e as String).toList(),
      stats: TeamStats.fromJson(json['stats'] as Map<String, dynamic>),
      achievements: (json['achievements'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      isVerified: json['isVerified'] as bool,
      isLive: json['isLive'] as bool,
      liveStreamUrl: json['liveStreamUrl'] as String?,
      followersCount: (json['followersCount'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastActive: DateTime.parse(json['lastActive'] as String),
    );

Map<String, dynamic> _$TeamModelToJson(TeamModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'logoUrl': instance.logoUrl,
      'bannerUrl': instance.bannerUrl,
      'category': instance.category,
      'members': instance.members,
      'stats': instance.stats,
      'achievements': instance.achievements,
      'isVerified': instance.isVerified,
      'isLive': instance.isLive,
      'liveStreamUrl': instance.liveStreamUrl,
      'followersCount': instance.followersCount,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastActive': instance.lastActive.toIso8601String(),
    };

TeamStats _$TeamStatsFromJson(Map<String, dynamic> json) => TeamStats(
      totalChallenges: (json['totalChallenges'] as num).toInt(),
      completedChallenges: (json['completedChallenges'] as num).toInt(),
      wonChallenges: (json['wonChallenges'] as num).toInt(),
      totalEarnings: (json['totalEarnings'] as num).toInt(),
      winRate: (json['winRate'] as num).toDouble(),
      averageRating: (json['averageRating'] as num).toDouble(),
      totalFollowers: (json['totalFollowers'] as num).toInt(),
      rankPosition: (json['rankPosition'] as num).toInt(),
    );

Map<String, dynamic> _$TeamStatsToJson(TeamStats instance) => <String, dynamic>{
      'totalChallenges': instance.totalChallenges,
      'completedChallenges': instance.completedChallenges,
      'wonChallenges': instance.wonChallenges,
      'totalEarnings': instance.totalEarnings,
      'winRate': instance.winRate,
      'averageRating': instance.averageRating,
      'totalFollowers': instance.totalFollowers,
      'rankPosition': instance.rankPosition,
    };
