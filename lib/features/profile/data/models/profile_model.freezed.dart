// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#custom-getters-and-methods');

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) {
  return _ProfileModel.fromJson(json);
}

/// @nodoc
mixin _$ProfileModel {
  String get uid => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  DateTime? get dateOfBirth => throw _privateConstructorUsedError;
  String? get gender => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get aboutMe => throw _privateConstructorUsedError;
  EducationModel? get education => throw _privateConstructorUsedError;
  CareerModel? get career => throw _privateConstructorUsedError;
  LifestyleModel? get lifestyle => throw _privateConstructorUsedError;
  FamilyModel? get family => throw _privateConstructorUsedError;
  PartnerPreferenceModel? get partnerPreference =>
      throw _privateConstructorUsedError;
  List<String> get photoUrls => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileModelCopyWith<ProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileModelCopyWith<$Res> {
  factory $ProfileModelCopyWith(
          ProfileModel value, $Res Function(ProfileModel) then) =
      _$ProfileModelCopyWithImpl<$Res, ProfileModel>;
  @useResult
  $Res call(
      {String uid,
      String name,
      DateTime? dateOfBirth,
      String? gender,
      String? location,
      String? aboutMe,
      EducationModel? education,
      CareerModel? career,
      LifestyleModel? lifestyle,
      FamilyModel? family,
      PartnerPreferenceModel? partnerPreference,
      List<String> photoUrls});

  $EducationModelCopyWith<$Res>? get education;
  $CareerModelCopyWith<$Res>? get career;
  $LifestyleModelCopyWith<$Res>? get lifestyle;
  $FamilyModelCopyWith<$Res>? get family;
  $PartnerPreferenceModelCopyWith<$Res>? get partnerPreference;
}

/// @nodoc
class _$ProfileModelCopyWithImpl<$Res, $Val extends ProfileModel>
    implements $ProfileModelCopyWith<$Res> {
  _$ProfileModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? name = null,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? location = freezed,
    Object? aboutMe = freezed,
    Object? education = freezed,
    Object? career = freezed,
    Object? lifestyle = freezed,
    Object? family = freezed,
    Object? partnerPreference = freezed,
    Object? photoUrls = null,
  }) {
    return _then(_value.copyWith(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      aboutMe: freezed == aboutMe
          ? _value.aboutMe
          : aboutMe // ignore: cast_nullable_to_non_nullable
              as String?,
      education: freezed == education
          ? _value.education
          : education // ignore: cast_nullable_to_non_nullable
              as EducationModel?,
      career: freezed == career
          ? _value.career
          : career // ignore: cast_nullable_to_non_nullable
              as CareerModel?,
      lifestyle: freezed == lifestyle
          ? _value.lifestyle
          : lifestyle // ignore: cast_nullable_to_non_nullable
              as LifestyleModel?,
      family: freezed == family
          ? _value.family
          : family // ignore: cast_nullable_to_non_nullable
              as FamilyModel?,
      partnerPreference: freezed == partnerPreference
          ? _value.partnerPreference
          : partnerPreference // ignore: cast_nullable_to_non_nullable
              as PartnerPreferenceModel?,
      photoUrls: null == photoUrls
          ? _value.photoUrls
          : photoUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $EducationModelCopyWith<$Res>? get education {
    if (_value.education == null) {
      return null;
    }

    return $EducationModelCopyWith<$Res>(_value.education!, (value) {
      return _then(_value.copyWith(education: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $CareerModelCopyWith<$Res>? get career {
    if (_value.career == null) {
      return null;
    }

    return $CareerModelCopyWith<$Res>(_value.career!, (value) {
      return _then(_value.copyWith(career: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $LifestyleModelCopyWith<$Res>? get lifestyle {
    if (_value.lifestyle == null) {
      return null;
    }

    return $LifestyleModelCopyWith<$Res>(_value.lifestyle!, (value) {
      return _then(_value.copyWith(lifestyle: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $FamilyModelCopyWith<$Res>? get family {
    if (_value.family == null) {
      return null;
    }

    return $FamilyModelCopyWith<$Res>(_value.family!, (value) {
      return _then(_value.copyWith(family: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PartnerPreferenceModelCopyWith<$Res>? get partnerPreference {
    if (_value.partnerPreference == null) {
      return null;
    }

    return $PartnerPreferenceModelCopyWith<$Res>(_value.partnerPreference!,
        (value) {
      return _then(_value.copyWith(partnerPreference: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$_ProfileModelCopyWith<$Res>
    implements $ProfileModelCopyWith<$Res> {
  factory _$$_ProfileModelCopyWith(
          _$_ProfileModel value, $Res Function(_$_ProfileModel) then) =
      __$$_ProfileModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String uid,
      String name,
      DateTime? dateOfBirth,
      String? gender,
      String? location,
      String? aboutMe,
      EducationModel? education,
      CareerModel? career,
      LifestyleModel? lifestyle,
      FamilyModel? family,
      PartnerPreferenceModel? partnerPreference,
      List<String> photoUrls});

  @override
  $EducationModelCopyWith<$Res>? get education;
  @override
  $CareerModelCopyWith<$Res>? get career;
  @override
  $LifestyleModelCopyWith<$Res>? get lifestyle;
  @override
  $FamilyModelCopyWith<$Res>? get family;
  @override
  $PartnerPreferenceModelCopyWith<$Res>? get partnerPreference;
}

/// @nodoc
class __$$_ProfileModelCopyWithImpl<$Res>
    extends _$ProfileModelCopyWithImpl<$Res, _$_ProfileModel>
    implements _$$_ProfileModelCopyWith<$Res> {
  __$$_ProfileModelCopyWithImpl(
      _$_ProfileModel _value, $Res Function(_$_ProfileModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? name = null,
    Object? dateOfBirth = freezed,
    Object? gender = freezed,
    Object? location = freezed,
    Object? aboutMe = freezed,
    Object? education = freezed,
    Object? career = freezed,
    Object? lifestyle = freezed,
    Object? family = freezed,
    Object? partnerPreference = freezed,
    Object? photoUrls = null,
  }) {
    return _then(_$_ProfileModel(
      uid: null == uid
          ? _value.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      dateOfBirth: freezed == dateOfBirth
          ? _value.dateOfBirth
          : dateOfBirth // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      aboutMe: freezed == aboutMe
          ? _value.aboutMe
          : aboutMe // ignore: cast_nullable_to_non_nullable
              as String?,
      education: freezed == education
          ? _value.education
          : education // ignore: cast_nullable_to_non_nullable
              as EducationModel?,
      career: freezed == career
          ? _value.career
          : career // ignore: cast_nullable_to_non_nullable
              as CareerModel?,
      lifestyle: freezed == lifestyle
          ? _value.lifestyle
          : lifestyle // ignore: cast_nullable_to_non_nullable
              as LifestyleModel?,
      family: freezed == family
          ? _value.family
          : family // ignore: cast_nullable_to_non_nullable
              as FamilyModel?,
      partnerPreference: freezed == partnerPreference
          ? _value.partnerPreference
          : partnerPreference // ignore: cast_nullable_to_non_nullable
              as PartnerPreferenceModel?,
      photoUrls: null == photoUrls
          ? _value._photoUrls
          : photoUrls // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_ProfileModel extends _ProfileModel {
  const _$_ProfileModel(
      {required this.uid,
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
      final List<String> photoUrls = const []})
      : _photoUrls = photoUrls,
        super._();

  factory _$_ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$$_ProfileModelFromJson(json);

  @override
  final String uid;
  @override
  final String name;
  @override
  final DateTime? dateOfBirth;
  @override
  final String? gender;
  @override
  final String? location;
  @override
  final String? aboutMe;
  @override
  final EducationModel? education;
  @override
  final CareerModel? career;
  @override
  final LifestyleModel? lifestyle;
  @override
  final FamilyModel? family;
  @override
  final PartnerPreferenceModel? partnerPreference;
  final List<String> _photoUrls;
  @override
  @JsonKey()
  List<String> get photoUrls {
    if (_photoUrls is EqualUnmodifiableListView) return _photoUrls;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_photoUrls);
  }

  @override
  String toString() {
    return 'ProfileModel(uid: $uid, name: $name, dateOfBirth: $dateOfBirth, gender: $gender, location: $location, aboutMe: $aboutMe, education: $education, career: $career, lifestyle: $lifestyle, family: $family, partnerPreference: $partnerPreference, photoUrls: $photoUrls)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_ProfileModel &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.dateOfBirth, dateOfBirth) ||
                other.dateOfBirth == dateOfBirth) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.aboutMe, aboutMe) || other.aboutMe == aboutMe) &&
            (identical(other.education, education) ||
                other.education == education) &&
            (identical(other.career, career) || other.career == career) &&
            (identical(other.lifestyle, lifestyle) ||
                other.lifestyle == lifestyle) &&
            (identical(other.family, family) || other.family == family) &&
            (identical(other.partnerPreference, partnerPreference) ||
                other.partnerPreference == partnerPreference) &&
            const DeepCollectionEquality()
                .equals(other._photoUrls, _photoUrls));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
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
      const DeepCollectionEquality().hash(_photoUrls));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_ProfileModelCopyWith<_$_ProfileModel> get copyWith =>
      __$$_ProfileModelCopyWithImpl<_$_ProfileModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_ProfileModelToJson(
      this,
    );
  }
}

abstract class _ProfileModel extends ProfileModel {
  const factory _ProfileModel(
      {required final String uid,
      required final String name,
      final DateTime? dateOfBirth,
      final String? gender,
      final String? location,
      final String? aboutMe,
      final EducationModel? education,
      final CareerModel? career,
      final LifestyleModel? lifestyle,
      final FamilyModel? family,
      final PartnerPreferenceModel? partnerPreference,
      final List<String> photoUrls}) = _$_ProfileModel;
  const _ProfileModel._() : super._();

  factory _ProfileModel.fromJson(Map<String, dynamic> json) =
      _$_ProfileModel.fromJson;

  @override
  String get uid;
  @override
  String get name;
  @override
  DateTime? get dateOfBirth;
  @override
  String? get gender;
  @override
  String? get location;
  @override
  String? get aboutMe;
  @override
  EducationModel? get education;
  @override
  CareerModel? get career;
  @override
  LifestyleModel? get lifestyle;
  @override
  FamilyModel? get family;
  @override
  PartnerPreferenceModel? get partnerPreference;
  @override
  List<String> get photoUrls;
  @override
  @JsonKey(ignore: true)
  _$$_ProfileModelCopyWith<_$_ProfileModel> get copyWith =>
      throw _privateConstructorUsedError;
}

EducationModel _$EducationModelFromJson(Map<String, dynamic> json) {
  return _EducationModel.fromJson(json);
}

/// @nodoc
mixin _$EducationModel {
  String get qualification => throw _privateConstructorUsedError;
  String get college => throw _privateConstructorUsedError;
  String get fieldOfStudy => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $EducationModelCopyWith<EducationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EducationModelCopyWith<$Res> {
  factory $EducationModelCopyWith(
          EducationModel value, $Res Function(EducationModel) then) =
      _$EducationModelCopyWithImpl<$Res, EducationModel>;
  @useResult
  $Res call({String qualification, String college, String fieldOfStudy});
}

/// @nodoc
class _$EducationModelCopyWithImpl<$Res, $Val extends EducationModel>
    implements $EducationModelCopyWith<$Res> {
  _$EducationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qualification = null,
    Object? college = null,
    Object? fieldOfStudy = null,
  }) {
    return _then(_value.copyWith(
      qualification: null == qualification
          ? _value.qualification
          : qualification // ignore: cast_nullable_to_non_nullable
              as String,
      college: null == college
          ? _value.college
          : college // ignore: cast_nullable_to_non_nullable
              as String,
      fieldOfStudy: null == fieldOfStudy
          ? _value.fieldOfStudy
          : fieldOfStudy // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_EducationModelCopyWith<$Res>
    implements $EducationModelCopyWith<$Res> {
  factory _$$_EducationModelCopyWith(
          _$_EducationModel value, $Res Function(_$_EducationModel) then) =
      __$$_EducationModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String qualification, String college, String fieldOfStudy});
}

/// @nodoc
class __$$_EducationModelCopyWithImpl<$Res>
    extends _$EducationModelCopyWithImpl<$Res, _$_EducationModel>
    implements _$$_EducationModelCopyWith<$Res> {
  __$$_EducationModelCopyWithImpl(
      _$_EducationModel _value, $Res Function(_$_EducationModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? qualification = null,
    Object? college = null,
    Object? fieldOfStudy = null,
  }) {
    return _then(_$_EducationModel(
      qualification: null == qualification
          ? _value.qualification
          : qualification // ignore: cast_nullable_to_non_nullable
              as String,
      college: null == college
          ? _value.college
          : college // ignore: cast_nullable_to_non_nullable
              as String,
      fieldOfStudy: null == fieldOfStudy
          ? _value.fieldOfStudy
          : fieldOfStudy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_EducationModel extends _EducationModel {
  const _$_EducationModel(
      {required this.qualification,
      required this.college,
      required this.fieldOfStudy})
      : super._();

  factory _$_EducationModel.fromJson(Map<String, dynamic> json) =>
      _$$_EducationModelFromJson(json);

  @override
  final String qualification;
  @override
  final String college;
  @override
  final String fieldOfStudy;

  @override
  String toString() {
    return 'EducationModel(qualification: $qualification, college: $college, fieldOfStudy: $fieldOfStudy)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_EducationModel &&
            (identical(other.qualification, qualification) ||
                other.qualification == qualification) &&
            (identical(other.college, college) || other.college == college) &&
            (identical(other.fieldOfStudy, fieldOfStudy) ||
                other.fieldOfStudy == fieldOfStudy));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, qualification, college, fieldOfStudy);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_EducationModelCopyWith<_$_EducationModel> get copyWith =>
      __$$_EducationModelCopyWithImpl<_$_EducationModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_EducationModelToJson(
      this,
    );
  }
}

abstract class _EducationModel extends EducationModel {
  const factory _EducationModel(
      {required final String qualification,
      required final String college,
      required final String fieldOfStudy}) = _$_EducationModel;
  const _EducationModel._() : super._();

  factory _EducationModel.fromJson(Map<String, dynamic> json) =
      _$_EducationModel.fromJson;

  @override
  String get qualification;
  @override
  String get college;
  @override
  String get fieldOfStudy;
  @override
  @JsonKey(ignore: true)
  _$$_EducationModelCopyWith<_$_EducationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

CareerModel _$CareerModelFromJson(Map<String, dynamic> json) {
  return _CareerModel.fromJson(json);
}

/// @nodoc
mixin _$CareerModel {
  String get profession => throw _privateConstructorUsedError;
  String get company => throw _privateConstructorUsedError;
  int? get experienceYears => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CareerModelCopyWith<CareerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CareerModelCopyWith<$Res> {
  factory $CareerModelCopyWith(
          CareerModel value, $Res Function(CareerModel) then) =
      _$CareerModelCopyWithImpl<$Res, CareerModel>;
  @useResult
  $Res call({String profession, String company, int? experienceYears});
}

/// @nodoc
class _$CareerModelCopyWithImpl<$Res, $Val extends CareerModel>
    implements $CareerModelCopyWith<$Res> {
  _$CareerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profession = null,
    Object? company = null,
    Object? experienceYears = freezed,
  }) {
    return _then(_value.copyWith(
      profession: null == profession
          ? _value.profession
          : profession // ignore: cast_nullable_to_non_nullable
              as String,
      company: null == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as String,
      experienceYears: freezed == experienceYears
          ? _value.experienceYears
          : experienceYears // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_CareerModelCopyWith<$Res>
    implements $CareerModelCopyWith<$Res> {
  factory _$$_CareerModelCopyWith(
          _$_CareerModel value, $Res Function(_$_CareerModel) then) =
      __$$_CareerModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String profession, String company, int? experienceYears});
}

/// @nodoc
class __$$_CareerModelCopyWithImpl<$Res>
    extends _$CareerModelCopyWithImpl<$Res, _$_CareerModel>
    implements _$$_CareerModelCopyWith<$Res> {
  __$$_CareerModelCopyWithImpl(
      _$_CareerModel _value, $Res Function(_$_CareerModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? profession = null,
    Object? company = null,
    Object? experienceYears = freezed,
  }) {
    return _then(_$_CareerModel(
      profession: null == profession
          ? _value.profession
          : profession // ignore: cast_nullable_to_non_nullable
              as String,
      company: null == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as String,
      experienceYears: freezed == experienceYears
          ? _value.experienceYears
          : experienceYears // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_CareerModel extends _CareerModel {
  const _$_CareerModel(
      {required this.profession, required this.company, this.experienceYears})
      : super._();

  factory _$_CareerModel.fromJson(Map<String, dynamic> json) =>
      _$$_CareerModelFromJson(json);

  @override
  final String profession;
  @override
  final String company;
  @override
  final int? experienceYears;

  @override
  String toString() {
    return 'CareerModel(profession: $profession, company: $company, experienceYears: $experienceYears)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_CareerModel &&
            (identical(other.profession, profession) ||
                other.profession == profession) &&
            (identical(other.company, company) || other.company == company) &&
            (identical(other.experienceYears, experienceYears) ||
                other.experienceYears == experienceYears));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, profession, company, experienceYears);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_CareerModelCopyWith<_$_CareerModel> get copyWith =>
      __$$_CareerModelCopyWithImpl<_$_CareerModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_CareerModelToJson(
      this,
    );
  }
}

abstract class _CareerModel extends CareerModel {
  const factory _CareerModel(
      {required final String profession,
      required final String company,
      final int? experienceYears}) = _$_CareerModel;
  const _CareerModel._() : super._();

  factory _CareerModel.fromJson(Map<String, dynamic> json) =
      _$_CareerModel.fromJson;

  @override
  String get profession;
  @override
  String get company;
  @override
  int? get experienceYears;
  @override
  @JsonKey(ignore: true)
  _$$_CareerModelCopyWith<_$_CareerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

LifestyleModel _$LifestyleModelFromJson(Map<String, dynamic> json) {
  return _LifestyleModel.fromJson(json);
}

/// @nodoc
mixin _$LifestyleModel {
  double? get heightCm => throw _privateConstructorUsedError;
  String? get foodPreference => throw _privateConstructorUsedError;
  String? get smoking => throw _privateConstructorUsedError;
  String? get drinking => throw _privateConstructorUsedError;
  List<String>? get interests => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LifestyleModelCopyWith<LifestyleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LifestyleModelCopyWith<$Res> {
  factory $LifestyleModelCopyWith(
          LifestyleModel value, $Res Function(LifestyleModel) then) =
      _$LifestyleModelCopyWithImpl<$Res, LifestyleModel>;
  @useResult
  $Res call(
      {double? heightCm,
      String? foodPreference,
      String? smoking,
      String? drinking,
      List<String>? interests});
}

/// @nodoc
class _$LifestyleModelCopyWithImpl<$Res, $Val extends LifestyleModel>
    implements $LifestyleModelCopyWith<$Res> {
  _$LifestyleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? heightCm = freezed,
    Object? foodPreference = freezed,
    Object? smoking = freezed,
    Object? drinking = freezed,
    Object? interests = freezed,
  }) {
    return _then(_value.copyWith(
      heightCm: freezed == heightCm
          ? _value.heightCm
          : heightCm // ignore: cast_nullable_to_non_nullable
              as double?,
      foodPreference: freezed == foodPreference
          ? _value.foodPreference
          : foodPreference // ignore: cast_nullable_to_non_nullable
              as String?,
      smoking: freezed == smoking
          ? _value.smoking
          : smoking // ignore: cast_nullable_to_non_nullable
              as String?,
      drinking: freezed == drinking
          ? _value.drinking
          : drinking // ignore: cast_nullable_to_non_nullable
              as String?,
      interests: freezed == interests
          ? _value.interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_LifestyleModelCopyWith<$Res>
    implements $LifestyleModelCopyWith<$Res> {
  factory _$$_LifestyleModelCopyWith(
          _$_LifestyleModel value, $Res Function(_$_LifestyleModel) then) =
      __$$_LifestyleModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double? heightCm,
      String? foodPreference,
      String? smoking,
      String? drinking,
      List<String>? interests});
}

/// @nodoc
class __$$_LifestyleModelCopyWithImpl<$Res>
    extends _$LifestyleModelCopyWithImpl<$Res, _$_LifestyleModel>
    implements _$$_LifestyleModelCopyWith<$Res> {
  __$$_LifestyleModelCopyWithImpl(
      _$_LifestyleModel _value, $Res Function(_$_LifestyleModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? heightCm = freezed,
    Object? foodPreference = freezed,
    Object? smoking = freezed,
    Object? drinking = freezed,
    Object? interests = freezed,
  }) {
    return _then(_$_LifestyleModel(
      heightCm: freezed == heightCm
          ? _value.heightCm
          : heightCm // ignore: cast_nullable_to_non_nullable
              as double?,
      foodPreference: freezed == foodPreference
          ? _value.foodPreference
          : foodPreference // ignore: cast_nullable_to_non_nullable
              as String?,
      smoking: freezed == smoking
          ? _value.smoking
          : smoking // ignore: cast_nullable_to_non_nullable
              as String?,
      drinking: freezed == drinking
          ? _value.drinking
          : drinking // ignore: cast_nullable_to_non_nullable
              as String?,
      interests: freezed == interests
          ? _value._interests
          : interests // ignore: cast_nullable_to_non_nullable
              as List<String>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_LifestyleModel extends _LifestyleModel {
  const _$_LifestyleModel(
      {this.heightCm,
      this.foodPreference,
      this.smoking,
      this.drinking,
      final List<String>? interests})
      : _interests = interests,
        super._();

  factory _$_LifestyleModel.fromJson(Map<String, dynamic> json) =>
      _$$_LifestyleModelFromJson(json);

  @override
  final double? heightCm;
  @override
  final String? foodPreference;
  @override
  final String? smoking;
  @override
  final String? drinking;
  final List<String>? _interests;
  @override
  List<String>? get interests {
    final value = _interests;
    if (value == null) return null;
    if (_interests is EqualUnmodifiableListView) return _interests;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'LifestyleModel(heightCm: $heightCm, foodPreference: $foodPreference, smoking: $smoking, drinking: $drinking, interests: $interests)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_LifestyleModel &&
            (identical(other.heightCm, heightCm) ||
                other.heightCm == heightCm) &&
            (identical(other.foodPreference, foodPreference) ||
                other.foodPreference == foodPreference) &&
            (identical(other.smoking, smoking) || other.smoking == smoking) &&
            (identical(other.drinking, drinking) ||
                other.drinking == drinking) &&
            const DeepCollectionEquality()
                .equals(other._interests, _interests));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, heightCm, foodPreference,
      smoking, drinking, const DeepCollectionEquality().hash(_interests));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_LifestyleModelCopyWith<_$_LifestyleModel> get copyWith =>
      __$$_LifestyleModelCopyWithImpl<_$_LifestyleModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_LifestyleModelToJson(
      this,
    );
  }
}

abstract class _LifestyleModel extends LifestyleModel {
  const factory _LifestyleModel(
      {final double? heightCm,
      final String? foodPreference,
      final String? smoking,
      final String? drinking,
      final List<String>? interests}) = _$_LifestyleModel;
  const _LifestyleModel._() : super._();

  factory _LifestyleModel.fromJson(Map<String, dynamic> json) =
      _$_LifestyleModel.fromJson;

  @override
  double? get heightCm;
  @override
  String? get foodPreference;
  @override
  String? get smoking;
  @override
  String? get drinking;
  @override
  List<String>? get interests;
  @override
  @JsonKey(ignore: true)
  _$$_LifestyleModelCopyWith<_$_LifestyleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

FamilyModel _$FamilyModelFromJson(Map<String, dynamic> json) {
  return _FamilyModel.fromJson(json);
}

/// @nodoc
mixin _$FamilyModel {
  String? get familyType => throw _privateConstructorUsedError;
  String? get familyLocation => throw _privateConstructorUsedError;
  int? get siblings => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FamilyModelCopyWith<FamilyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FamilyModelCopyWith<$Res> {
  factory $FamilyModelCopyWith(
          FamilyModel value, $Res Function(FamilyModel) then) =
      _$FamilyModelCopyWithImpl<$Res, FamilyModel>;
  @useResult
  $Res call({String? familyType, String? familyLocation, int? siblings});
}

/// @nodoc
class _$FamilyModelCopyWithImpl<$Res, $Val extends FamilyModel>
    implements $FamilyModelCopyWith<$Res> {
  _$FamilyModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? familyType = freezed,
    Object? familyLocation = freezed,
    Object? siblings = freezed,
  }) {
    return _then(_value.copyWith(
      familyType: freezed == familyType
          ? _value.familyType
          : familyType // ignore: cast_nullable_to_non_nullable
              as String?,
      familyLocation: freezed == familyLocation
          ? _value.familyLocation
          : familyLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      siblings: freezed == siblings
          ? _value.siblings
          : siblings // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_FamilyModelCopyWith<$Res>
    implements $FamilyModelCopyWith<$Res> {
  factory _$$_FamilyModelCopyWith(
          _$_FamilyModel value, $Res Function(_$_FamilyModel) then) =
      __$$_FamilyModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? familyType, String? familyLocation, int? siblings});
}

/// @nodoc
class __$$_FamilyModelCopyWithImpl<$Res>
    extends _$FamilyModelCopyWithImpl<$Res, _$_FamilyModel>
    implements _$$_FamilyModelCopyWith<$Res> {
  __$$_FamilyModelCopyWithImpl(
      _$_FamilyModel _value, $Res Function(_$_FamilyModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? familyType = freezed,
    Object? familyLocation = freezed,
    Object? siblings = freezed,
  }) {
    return _then(_$_FamilyModel(
      familyType: freezed == familyType
          ? _value.familyType
          : familyType // ignore: cast_nullable_to_non_nullable
              as String?,
      familyLocation: freezed == familyLocation
          ? _value.familyLocation
          : familyLocation // ignore: cast_nullable_to_non_nullable
              as String?,
      siblings: freezed == siblings
          ? _value.siblings
          : siblings // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_FamilyModel extends _FamilyModel {
  const _$_FamilyModel({this.familyType, this.familyLocation, this.siblings})
      : super._();

  factory _$_FamilyModel.fromJson(Map<String, dynamic> json) =>
      _$$_FamilyModelFromJson(json);

  @override
  final String? familyType;
  @override
  final String? familyLocation;
  @override
  final int? siblings;

  @override
  String toString() {
    return 'FamilyModel(familyType: $familyType, familyLocation: $familyLocation, siblings: $siblings)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_FamilyModel &&
            (identical(other.familyType, familyType) ||
                other.familyType == familyType) &&
            (identical(other.familyLocation, familyLocation) ||
                other.familyLocation == familyLocation) &&
            (identical(other.siblings, siblings) ||
                other.siblings == siblings));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, familyType, familyLocation, siblings);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_FamilyModelCopyWith<_$_FamilyModel> get copyWith =>
      __$$_FamilyModelCopyWithImpl<_$_FamilyModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_FamilyModelToJson(
      this,
    );
  }
}

abstract class _FamilyModel extends FamilyModel {
  const factory _FamilyModel(
      {final String? familyType,
      final String? familyLocation,
      final int? siblings}) = _$_FamilyModel;
  const _FamilyModel._() : super._();

  factory _FamilyModel.fromJson(Map<String, dynamic> json) =
      _$_FamilyModel.fromJson;

  @override
  String? get familyType;
  @override
  String? get familyLocation;
  @override
  int? get siblings;
  @override
  @JsonKey(ignore: true)
  _$$_FamilyModelCopyWith<_$_FamilyModel> get copyWith =>
      throw _privateConstructorUsedError;
}

PartnerPreferenceModel _$PartnerPreferenceModelFromJson(
    Map<String, dynamic> json) {
  return _PartnerPreferenceModel.fromJson(json);
}

/// @nodoc
mixin _$PartnerPreferenceModel {
  int? get minAge => throw _privateConstructorUsedError;
  int? get maxAge => throw _privateConstructorUsedError;
  String? get location => throw _privateConstructorUsedError;
  String? get education => throw _privateConstructorUsedError;
  String? get profession => throw _privateConstructorUsedError;
  String? get lifestyle => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PartnerPreferenceModelCopyWith<PartnerPreferenceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartnerPreferenceModelCopyWith<$Res> {
  factory $PartnerPreferenceModelCopyWith(PartnerPreferenceModel value,
          $Res Function(PartnerPreferenceModel) then) =
      _$PartnerPreferenceModelCopyWithImpl<$Res, PartnerPreferenceModel>;
  @useResult
  $Res call(
      {int? minAge,
      int? maxAge,
      String? location,
      String? education,
      String? profession,
      String? lifestyle});
}

/// @nodoc
class _$PartnerPreferenceModelCopyWithImpl<$Res,
        $Val extends PartnerPreferenceModel>
    implements $PartnerPreferenceModelCopyWith<$Res> {
  _$PartnerPreferenceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minAge = freezed,
    Object? maxAge = freezed,
    Object? location = freezed,
    Object? education = freezed,
    Object? profession = freezed,
    Object? lifestyle = freezed,
  }) {
    return _then(_value.copyWith(
      minAge: freezed == minAge
          ? _value.minAge
          : minAge // ignore: cast_nullable_to_non_nullable
              as int?,
      maxAge: freezed == maxAge
          ? _value.maxAge
          : maxAge // ignore: cast_nullable_to_non_nullable
              as int?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      education: freezed == education
          ? _value.education
          : education // ignore: cast_nullable_to_non_nullable
              as String?,
      profession: freezed == profession
          ? _value.profession
          : profession // ignore: cast_nullable_to_non_nullable
              as String?,
      lifestyle: freezed == lifestyle
          ? _value.lifestyle
          : lifestyle // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$_PartnerPreferenceModelCopyWith<$Res>
    implements $PartnerPreferenceModelCopyWith<$Res> {
  factory _$$_PartnerPreferenceModelCopyWith(_$_PartnerPreferenceModel value,
          $Res Function(_$_PartnerPreferenceModel) then) =
      __$$_PartnerPreferenceModelCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? minAge,
      int? maxAge,
      String? location,
      String? education,
      String? profession,
      String? lifestyle});
}

/// @nodoc
class __$$_PartnerPreferenceModelCopyWithImpl<$Res>
    extends _$PartnerPreferenceModelCopyWithImpl<$Res,
        _$_PartnerPreferenceModel>
    implements _$$_PartnerPreferenceModelCopyWith<$Res> {
  __$$_PartnerPreferenceModelCopyWithImpl(_$_PartnerPreferenceModel _value,
      $Res Function(_$_PartnerPreferenceModel) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? minAge = freezed,
    Object? maxAge = freezed,
    Object? location = freezed,
    Object? education = freezed,
    Object? profession = freezed,
    Object? lifestyle = freezed,
  }) {
    return _then(_$_PartnerPreferenceModel(
      minAge: freezed == minAge
          ? _value.minAge
          : minAge // ignore: cast_nullable_to_non_nullable
              as int?,
      maxAge: freezed == maxAge
          ? _value.maxAge
          : maxAge // ignore: cast_nullable_to_non_nullable
              as int?,
      location: freezed == location
          ? _value.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      education: freezed == education
          ? _value.education
          : education // ignore: cast_nullable_to_non_nullable
              as String?,
      profession: freezed == profession
          ? _value.profession
          : profession // ignore: cast_nullable_to_non_nullable
              as String?,
      lifestyle: freezed == lifestyle
          ? _value.lifestyle
          : lifestyle // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$_PartnerPreferenceModel extends _PartnerPreferenceModel {
  const _$_PartnerPreferenceModel(
      {this.minAge,
      this.maxAge,
      this.location,
      this.education,
      this.profession,
      this.lifestyle})
      : super._();

  factory _$_PartnerPreferenceModel.fromJson(Map<String, dynamic> json) =>
      _$$_PartnerPreferenceModelFromJson(json);

  @override
  final int? minAge;
  @override
  final int? maxAge;
  @override
  final String? location;
  @override
  final String? education;
  @override
  final String? profession;
  @override
  final String? lifestyle;

  @override
  String toString() {
    return 'PartnerPreferenceModel(minAge: $minAge, maxAge: $maxAge, location: $location, education: $education, profession: $profession, lifestyle: $lifestyle)';
  }

  @override
  bool operator ==(dynamic other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$_PartnerPreferenceModel &&
            (identical(other.minAge, minAge) || other.minAge == minAge) &&
            (identical(other.maxAge, maxAge) || other.maxAge == maxAge) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.education, education) ||
                other.education == education) &&
            (identical(other.profession, profession) ||
                other.profession == profession) &&
            (identical(other.lifestyle, lifestyle) ||
                other.lifestyle == lifestyle));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, minAge, maxAge, location, education, profession, lifestyle);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$_PartnerPreferenceModelCopyWith<_$_PartnerPreferenceModel> get copyWith =>
      __$$_PartnerPreferenceModelCopyWithImpl<_$_PartnerPreferenceModel>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$_PartnerPreferenceModelToJson(
      this,
    );
  }
}

abstract class _PartnerPreferenceModel extends PartnerPreferenceModel {
  const factory _PartnerPreferenceModel(
      {final int? minAge,
      final int? maxAge,
      final String? location,
      final String? education,
      final String? profession,
      final String? lifestyle}) = _$_PartnerPreferenceModel;
  const _PartnerPreferenceModel._() : super._();

  factory _PartnerPreferenceModel.fromJson(Map<String, dynamic> json) =
      _$_PartnerPreferenceModel.fromJson;

  @override
  int? get minAge;
  @override
  int? get maxAge;
  @override
  String? get location;
  @override
  String? get education;
  @override
  String? get profession;
  @override
  String? get lifestyle;
  @override
  @JsonKey(ignore: true)
  _$$_PartnerPreferenceModelCopyWith<_$_PartnerPreferenceModel> get copyWith =>
      throw _privateConstructorUsedError;
}
