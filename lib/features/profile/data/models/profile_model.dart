// lib/features/profile/data/models/profile_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/profile.dart';

part 'profile_model.freezed.dart';
part 'profile_model.g.dart';

@freezed
class ProfileModel with _$ProfileModel {
  const ProfileModel._();

  const factory ProfileModel({
    required String uid,
    required String name,
    DateTime? dateOfBirth,
    String? gender,
    String? location,
    String? aboutMe,
    EducationModel? education,
    CareerModel? career,
    LifestyleModel? lifestyle,
    FamilyModel? family,
    PartnerPreferenceModel? partnerPreference,
    @Default([]) List<String> photoUrls,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

  factory ProfileModel.fromDomain(Profile profile) => ProfileModel(
        uid: profile.uid,
        name: profile.name,
        dateOfBirth: profile.dateOfBirth,
        gender: profile.gender,
        location: profile.location,
        aboutMe: profile.aboutMe,
        education: profile.education == null ? null : EducationModel.fromDomain(profile.education!),
        career: profile.career == null ? null : CareerModel.fromDomain(profile.career!),
        lifestyle: profile.lifestyle == null ? null : LifestyleModel.fromDomain(profile.lifestyle!),
        family: profile.family == null ? null : FamilyModel.fromDomain(profile.family!),
        partnerPreference: profile.partnerPreference == null ? null : PartnerPreferenceModel.fromDomain(profile.partnerPreference!),
        photoUrls: profile.photoUrls,
      );

  Profile toDomain() => Profile(
        uid: uid,
        name: name,
        dateOfBirth: dateOfBirth,
        gender: gender,
        location: location,
        aboutMe: aboutMe,
        education: education?.toDomain(),
        career: career?.toDomain(),
        lifestyle: lifestyle?.toDomain(),
        family: family?.toDomain(),
        partnerPreference: partnerPreference?.toDomain(),
        photoUrls: photoUrls,
      );
}

@freezed
class EducationModel with _$EducationModel {
  const EducationModel._();

  const factory EducationModel({
    required String qualification,
    required String college,
    required String fieldOfStudy,
  }) = _EducationModel;

  factory EducationModel.fromJson(Map<String, dynamic> json) => _$EducationModelFromJson(json);

  factory EducationModel.fromDomain(Education education) => EducationModel(
        qualification: education.qualification,
        college: education.college,
        fieldOfStudy: education.fieldOfStudy,
      );

  Education toDomain() => Education(
        qualification: qualification,
        college: college,
        fieldOfStudy: fieldOfStudy,
      );
}

@freezed
class CareerModel with _$CareerModel {
  const CareerModel._();

  const factory CareerModel({
    required String profession,
    required String company,
    int? experienceYears,
  }) = _CareerModel;

  factory CareerModel.fromJson(Map<String, dynamic> json) => _$CareerModelFromJson(json);

  factory CareerModel.fromDomain(Career career) => CareerModel(
        profession: career.profession,
        company: career.company,
        experienceYears: career.experienceYears,
      );

  Career toDomain() => Career(
        profession: profession,
        company: company,
        experienceYears: experienceYears,
      );
}

@freezed
class LifestyleModel with _$LifestyleModel {
  const LifestyleModel._();

  const factory LifestyleModel({
    double? heightCm,
    String? foodPreference,
    String? smoking,
    String? drinking,
    List<String>? interests,
  }) = _LifestyleModel;

  factory LifestyleModel.fromJson(Map<String, dynamic> json) => _$LifestyleModelFromJson(json);

  factory LifestyleModel.fromDomain(Lifestyle lifestyle) => LifestyleModel(
        heightCm: lifestyle.heightCm,
        foodPreference: lifestyle.foodPreference,
        smoking: lifestyle.smoking,
        drinking: lifestyle.drinking,
        interests: lifestyle.interests,
      );

  Lifestyle toDomain() => Lifestyle(
        heightCm: heightCm,
        foodPreference: foodPreference,
        smoking: smoking,
        drinking: drinking,
        interests: interests,
      );
}

@freezed
class FamilyModel with _$FamilyModel {
  const FamilyModel._();

  const factory FamilyModel({
    String? familyType,
    String? familyLocation,
    int? siblings,
  }) = _FamilyModel;

  factory FamilyModel.fromJson(Map<String, dynamic> json) => _$FamilyModelFromJson(json);

  factory FamilyModel.fromDomain(Family family) => FamilyModel(
        familyType: family.familyType,
        familyLocation: family.familyLocation,
        siblings: family.siblings,
      );

  Family toDomain() => Family(
        familyType: familyType,
        familyLocation: familyLocation,
        siblings: siblings,
      );
}

@freezed
class PartnerPreferenceModel with _$PartnerPreferenceModel {
  const PartnerPreferenceModel._();

  const factory PartnerPreferenceModel({
    int? minAge,
    int? maxAge,
    String? location,
    String? education,
    String? profession,
    String? lifestyle,
  }) = _PartnerPreferenceModel;

  factory PartnerPreferenceModel.fromJson(Map<String, dynamic> json) => _$PartnerPreferenceModelFromJson(json);

  factory PartnerPreferenceModel.fromDomain(PartnerPreference pref) => PartnerPreferenceModel(
        minAge: pref.minAge,
        maxAge: pref.maxAge,
        location: pref.location,
        education: pref.education,
        profession: pref.profession,
        lifestyle: pref.lifestyle,
      );

  PartnerPreference toDomain() => PartnerPreference(
        minAge: minAge,
        maxAge: maxAge,
        location: location,
        education: education,
        profession: profession,
        lifestyle: lifestyle,
      );
}
