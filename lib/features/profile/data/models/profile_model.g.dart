// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$_ProfileModel _$$_ProfileModelFromJson(Map<String, dynamic> json) =>
    _$_ProfileModel(
      uid: json['uid'] as String,
      name: json['name'] as String,
      dateOfBirth: json['dateOfBirth'] == null
          ? null
          : DateTime.parse(json['dateOfBirth'] as String),
      gender: json['gender'] as String?,
      location: json['location'] as String?,
      aboutMe: json['aboutMe'] as String?,
      education: json['education'] == null
          ? null
          : EducationModel.fromJson(json['education'] as Map<String, dynamic>),
      career: json['career'] == null
          ? null
          : CareerModel.fromJson(json['career'] as Map<String, dynamic>),
      lifestyle: json['lifestyle'] == null
          ? null
          : LifestyleModel.fromJson(json['lifestyle'] as Map<String, dynamic>),
      family: json['family'] == null
          ? null
          : FamilyModel.fromJson(json['family'] as Map<String, dynamic>),
      partnerPreference: json['partnerPreference'] == null
          ? null
          : PartnerPreferenceModel.fromJson(
              json['partnerPreference'] as Map<String, dynamic>),
      photoUrls: (json['photoUrls'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$_ProfileModelToJson(_$_ProfileModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'dateOfBirth': instance.dateOfBirth?.toIso8601String(),
      'gender': instance.gender,
      'location': instance.location,
      'aboutMe': instance.aboutMe,
      'education': instance.education,
      'career': instance.career,
      'lifestyle': instance.lifestyle,
      'family': instance.family,
      'partnerPreference': instance.partnerPreference,
      'photoUrls': instance.photoUrls,
    };

_$_EducationModel _$$_EducationModelFromJson(Map<String, dynamic> json) =>
    _$_EducationModel(
      qualification: json['qualification'] as String,
      college: json['college'] as String,
      fieldOfStudy: json['fieldOfStudy'] as String,
    );

Map<String, dynamic> _$$_EducationModelToJson(_$_EducationModel instance) =>
    <String, dynamic>{
      'qualification': instance.qualification,
      'college': instance.college,
      'fieldOfStudy': instance.fieldOfStudy,
    };

_$_CareerModel _$$_CareerModelFromJson(Map<String, dynamic> json) =>
    _$_CareerModel(
      profession: json['profession'] as String,
      company: json['company'] as String,
      experienceYears: (json['experienceYears'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$_CareerModelToJson(_$_CareerModel instance) =>
    <String, dynamic>{
      'profession': instance.profession,
      'company': instance.company,
      'experienceYears': instance.experienceYears,
    };

_$_LifestyleModel _$$_LifestyleModelFromJson(Map<String, dynamic> json) =>
    _$_LifestyleModel(
      heightCm: (json['heightCm'] as num?)?.toDouble(),
      foodPreference: json['foodPreference'] as String?,
      smoking: json['smoking'] as String?,
      drinking: json['drinking'] as String?,
      interests: (json['interests'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$$_LifestyleModelToJson(_$_LifestyleModel instance) =>
    <String, dynamic>{
      'heightCm': instance.heightCm,
      'foodPreference': instance.foodPreference,
      'smoking': instance.smoking,
      'drinking': instance.drinking,
      'interests': instance.interests,
    };

_$_FamilyModel _$$_FamilyModelFromJson(Map<String, dynamic> json) =>
    _$_FamilyModel(
      familyType: json['familyType'] as String?,
      familyLocation: json['familyLocation'] as String?,
      siblings: (json['siblings'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$_FamilyModelToJson(_$_FamilyModel instance) =>
    <String, dynamic>{
      'familyType': instance.familyType,
      'familyLocation': instance.familyLocation,
      'siblings': instance.siblings,
    };

_$_PartnerPreferenceModel _$$_PartnerPreferenceModelFromJson(
        Map<String, dynamic> json) =>
    _$_PartnerPreferenceModel(
      minAge: (json['minAge'] as num?)?.toInt(),
      maxAge: (json['maxAge'] as num?)?.toInt(),
      location: json['location'] as String?,
      education: json['education'] as String?,
      profession: json['profession'] as String?,
      lifestyle: json['lifestyle'] as String?,
    );

Map<String, dynamic> _$$_PartnerPreferenceModelToJson(
        _$_PartnerPreferenceModel instance) =>
    <String, dynamic>{
      'minAge': instance.minAge,
      'maxAge': instance.maxAge,
      'location': instance.location,
      'education': instance.education,
      'profession': instance.profession,
      'lifestyle': instance.lifestyle,
    };
