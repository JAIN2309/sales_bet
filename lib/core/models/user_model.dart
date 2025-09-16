import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends Equatable {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final String? phoneNumber;
  final int credits;
  final int totalEarnings;
  final int totalBets;
  final int winRate;
  final List<String> followedTeams;
  final List<String> followedAthletes;
  final List<String> achievements;
  final DateTime createdAt;
  final DateTime lastActive;
  final bool isVerified;
  final UserPreferences preferences;

  const UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.phoneNumber,
    required this.credits,
    required this.totalEarnings,
    required this.totalBets,
    required this.winRate,
    required this.followedTeams,
    required this.followedAthletes,
    required this.achievements,
    required this.createdAt,
    required this.lastActive,
    required this.isVerified,
    required this.preferences,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    String? phoneNumber,
    int? credits,
    int? totalEarnings,
    int? totalBets,
    int? winRate,
    List<String>? followedTeams,
    List<String>? followedAthletes,
    List<String>? achievements,
    DateTime? createdAt,
    DateTime? lastActive,
    bool? isVerified,
    UserPreferences? preferences,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      credits: credits ?? this.credits,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      totalBets: totalBets ?? this.totalBets,
      winRate: winRate ?? this.winRate,
      followedTeams: followedTeams ?? this.followedTeams,
      followedAthletes: followedAthletes ?? this.followedAthletes,
      achievements: achievements ?? this.achievements,
      createdAt: createdAt ?? this.createdAt,
      lastActive: lastActive ?? this.lastActive,
      isVerified: isVerified ?? this.isVerified,
      preferences: preferences ?? this.preferences,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        displayName,
        photoUrl,
        phoneNumber,
        credits,
        totalEarnings,
        totalBets,
        winRate,
        followedTeams,
        followedAthletes,
        achievements,
        createdAt,
        lastActive,
        isVerified,
        preferences,
      ];
}

@JsonSerializable()
class UserPreferences extends Equatable {
  final bool isDarkMode;
  final bool pushNotifications;
  final bool emailNotifications;
  final bool liveStreamNotifications;
  final bool betResultNotifications;
  final String language;
  final String currency;

  const UserPreferences({
    required this.isDarkMode,
    required this.pushNotifications,
    required this.emailNotifications,
    required this.liveStreamNotifications,
    required this.betResultNotifications,
    required this.language,
    required this.currency,
  });

  factory UserPreferences.fromJson(Map<String, dynamic> json) => _$UserPreferencesFromJson(json);
  Map<String, dynamic> toJson() => _$UserPreferencesToJson(this);

  factory UserPreferences.defaultPreferences() {
    return const UserPreferences(
      isDarkMode: false,
      pushNotifications: true,
      emailNotifications: true,
      liveStreamNotifications: true,
      betResultNotifications: true,
      language: 'en',
      currency: 'USD',
    );
  }

  UserPreferences copyWith({
    bool? isDarkMode,
    bool? pushNotifications,
    bool? emailNotifications,
    bool? liveStreamNotifications,
    bool? betResultNotifications,
    String? language,
    String? currency,
  }) {
    return UserPreferences(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      liveStreamNotifications: liveStreamNotifications ?? this.liveStreamNotifications,
      betResultNotifications: betResultNotifications ?? this.betResultNotifications,
      language: language ?? this.language,
      currency: currency ?? this.currency,
    );
  }

  @override
  List<Object?> get props => [
        isDarkMode,
        pushNotifications,
        emailNotifications,
        liveStreamNotifications,
        betResultNotifications,
        language,
        currency,
      ];
}
