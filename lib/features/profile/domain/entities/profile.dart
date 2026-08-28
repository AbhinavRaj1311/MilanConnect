// lib/features/profile/domain/entities/profile.dart
import 'package:equatable/equatable.dart';

class Profile extends Equatable {
  final String uid;
  final String name;
  final DateTime? dateOfBirth;
  final String? gender;
  final String? location;
  final String? aboutMe;
  final Education? education;
  final Career? career;
  final Lifestyle? lifestyle;
  final Family? family;
  final PartnerPreference? partnerPreference;
  final List<String> photoUrls;

  const Profile({
    required this.uid,
    required this.name,
    this.dateOfBirth,
    this.gender,
    this.location,
    this.aboutMe,
    this.education,
    this.career,
    this.lifestyle,
    this.family,
    this.partnerPreference,
    this.photoUrls = const [],
  });

  @override
  List<Object?> get props => [
        uid,
        name,
        dateOfBirth,
        gender,
        location,
        aboutMe,
        education,
        career,
        lifestyle,
        family,
        partnerPreference,
        photoUrls,
      ];
}

class Education extends Equatable {
  final String qualification;
  final String college;
  final String fieldOfStudy;

  const Education({
    required this.qualification,
    required this.college,
    required this.fieldOfStudy,
  });

  @override
  List<Object?> get props => [qualification, college, fieldOfStudy];
}

class Career extends Equatable {
  final String profession;
  final String company;
  final int? experienceYears;

  const Career({
    required this.profession,
    required this.company,
    this.experienceYears,
  });

  @override
  List<Object?> get props => [profession, company, experienceYears];
}

class Lifestyle extends Equatable {
  final double? heightCm;
  final String? foodPreference;
  final String? smoking;
  final String? drinking;
  final List<String>? interests;

  const Lifestyle({
    this.heightCm,
    this.foodPreference,
    this.smoking,
    this.drinking,
    this.interests,
  });

  @override
  List<Object?> get props => [heightCm, foodPreference, smoking, drinking, interests];
}

class Family extends Equatable {
  final String? familyType;
  final String? familyLocation;
  final int? siblings;

  const Family({
    this.familyType,
    this.familyLocation,
    this.siblings,
  });

  @override
  List<Object?> get props => [familyType, familyLocation, siblings];
}

class PartnerPreference extends Equatable {
  final int? minAge;
  final int? maxAge;
  final String? location;
  final String? education;
  final String? profession;
  final String? lifestyle;

  const PartnerPreference({
    this.minAge,
    this.maxAge,
    this.location,
    this.education,
    this.profession,
    this.lifestyle,
  });

  @override
  List<Object?> get props => [minAge, maxAge, location, education, profession, lifestyle];
}
