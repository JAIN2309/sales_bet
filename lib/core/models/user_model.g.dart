// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      displayName: json['displayName'] as String,
      photoUrl: json['photoUrl'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      credits: (json['credits'] as num).toInt(),
      totalEarnings: (json['totalEarnings'] as num).toInt(),
      totalBets: (json['totalBets'] as num).toInt(),
      winRate: (json['winRate'] as num).toInt(),
      followedTeams: (json['followedTeams'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      followedAthletes: (json['followedAthletes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      achievements: (json['achievements'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastActive: DateTime.parse(json['lastActive'] as String),
      isVerified: json['isVerified'] as bool,
      preferences:
          UserPreferences.fromJson(json['preferences'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'displayName': instance.displayName,
      'photoUrl': instance.photoUrl,
      'phoneNumber': instance.phoneNumber,
      'credits': instance.credits,
      'totalEarnings': instance.totalEarnings,
      'totalBets': instance.totalBets,
      'winRate': instance.winRate,
      'followedTeams': instance.followedTeams,
      'followedAthletes': instance.followedAthletes,
      'achievements': instance.achievements,
      'createdAt': instance.createdAt.toIso8601String(),
      'lastActive': instance.lastActive.toIso8601String(),
      'isVerified': instance.isVerified,
      'preferences': instance.preferences,
    };

UserPreferences _$UserPreferencesFromJson(Map<String, dynamic> json) =>
    UserPreferences(
      isDarkMode: json['isDarkMode'] as bool,
      pushNotifications: json['pushNotifications'] as bool,
      emailNotifications: json['emailNotifications'] as bool,
      liveStreamNotifications: json['liveStreamNotifications'] as bool,
      betResultNotifications: json['betResultNotifications'] as bool,
      language: json['language'] as String,
      currency: json['currency'] as String,
    );

Map<String, dynamic> _$UserPreferencesToJson(UserPreferences instance) =>
    <String, dynamic>{
      'isDarkMode': instance.isDarkMode,
      'pushNotifications': instance.pushNotifications,
      'emailNotifications': instance.emailNotifications,
      'liveStreamNotifications': instance.liveStreamNotifications,
      'betResultNotifications': instance.betResultNotifications,
      'language': instance.language,
      'currency': instance.currency,
    };
