// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ParentSettingsTable extends ParentSettings
    with TableInfo<$ParentSettingsTable, ParentSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ParentSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      check: () => id.equals(1),
      type: DriftSqlType.int,
      requiredDuringInsert: false);
  static const VerificationMeta _pinHashMeta =
      const VerificationMeta('pinHash');
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
      'pin_hash', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<AppLocale, String> parentLocale =
      GeneratedColumn<String>('parent_locale', aliasedName, false,
              check: () => parentLocale.isIn(AppLocale.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<AppLocale>(
              $ParentSettingsTable.$converterparentLocale);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _weeklyFamilyGoalMeta =
      const VerificationMeta('weeklyFamilyGoal');
  @override
  late final GeneratedColumn<int> weeklyFamilyGoal = GeneratedColumn<int>(
      'weekly_family_goal', aliasedName, true,
      check: () => ComparableExpr(weeklyFamilyGoal).isBetweenValues(1, 500),
      type: DriftSqlType.int,
      requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, pinHash, parentLocale, createdAt, weeklyFamilyGoal];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'parent_settings';
  @override
  VerificationContext validateIntegrity(Insertable<ParentSettingsRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('pin_hash')) {
      context.handle(_pinHashMeta,
          pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta));
    } else if (isInserting) {
      context.missing(_pinHashMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('weekly_family_goal')) {
      context.handle(
          _weeklyFamilyGoalMeta,
          weeklyFamilyGoal.isAcceptableOrUnknown(
              data['weekly_family_goal']!, _weeklyFamilyGoalMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ParentSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ParentSettingsRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      pinHash: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}pin_hash'])!,
      parentLocale: $ParentSettingsTable.$converterparentLocale.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}parent_locale'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      weeklyFamilyGoal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}weekly_family_goal']),
    );
  }

  @override
  $ParentSettingsTable createAlias(String alias) {
    return $ParentSettingsTable(attachedDatabase, alias);
  }

  static TypeConverter<AppLocale, String> $converterparentLocale =
      AppLocale.converter;
}

class ParentSettingsRow extends DataClass
    implements Insertable<ParentSettingsRow> {
  final int id;

  /// `pbkdf2-sha256$<itérations>$<sel b64>$<hash b64>`.
  final String pinHash;
  final AppLocale parentLocale;
  final int createdAt;

  /// Objectif du défi familial hebdomadaire (activités réussies ensemble) ;
  /// null = objectif par défaut selon le nombre de profils (T4.7).
  final int? weeklyFamilyGoal;
  const ParentSettingsRow(
      {required this.id,
      required this.pinHash,
      required this.parentLocale,
      required this.createdAt,
      this.weeklyFamilyGoal});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['pin_hash'] = Variable<String>(pinHash);
    {
      map['parent_locale'] = Variable<String>(
          $ParentSettingsTable.$converterparentLocale.toSql(parentLocale));
    }
    map['created_at'] = Variable<int>(createdAt);
    if (!nullToAbsent || weeklyFamilyGoal != null) {
      map['weekly_family_goal'] = Variable<int>(weeklyFamilyGoal);
    }
    return map;
  }

  ParentSettingsCompanion toCompanion(bool nullToAbsent) {
    return ParentSettingsCompanion(
      id: Value(id),
      pinHash: Value(pinHash),
      parentLocale: Value(parentLocale),
      createdAt: Value(createdAt),
      weeklyFamilyGoal: weeklyFamilyGoal == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyFamilyGoal),
    );
  }

  factory ParentSettingsRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ParentSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      pinHash: serializer.fromJson<String>(json['pinHash']),
      parentLocale: serializer.fromJson<AppLocale>(json['parentLocale']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      weeklyFamilyGoal: serializer.fromJson<int?>(json['weeklyFamilyGoal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'pinHash': serializer.toJson<String>(pinHash),
      'parentLocale': serializer.toJson<AppLocale>(parentLocale),
      'createdAt': serializer.toJson<int>(createdAt),
      'weeklyFamilyGoal': serializer.toJson<int?>(weeklyFamilyGoal),
    };
  }

  ParentSettingsRow copyWith(
          {int? id,
          String? pinHash,
          AppLocale? parentLocale,
          int? createdAt,
          Value<int?> weeklyFamilyGoal = const Value.absent()}) =>
      ParentSettingsRow(
        id: id ?? this.id,
        pinHash: pinHash ?? this.pinHash,
        parentLocale: parentLocale ?? this.parentLocale,
        createdAt: createdAt ?? this.createdAt,
        weeklyFamilyGoal: weeklyFamilyGoal.present
            ? weeklyFamilyGoal.value
            : this.weeklyFamilyGoal,
      );
  ParentSettingsRow copyWithCompanion(ParentSettingsCompanion data) {
    return ParentSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      parentLocale: data.parentLocale.present
          ? data.parentLocale.value
          : this.parentLocale,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      weeklyFamilyGoal: data.weeklyFamilyGoal.present
          ? data.weeklyFamilyGoal.value
          : this.weeklyFamilyGoal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ParentSettingsRow(')
          ..write('id: $id, ')
          ..write('pinHash: $pinHash, ')
          ..write('parentLocale: $parentLocale, ')
          ..write('createdAt: $createdAt, ')
          ..write('weeklyFamilyGoal: $weeklyFamilyGoal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, pinHash, parentLocale, createdAt, weeklyFamilyGoal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ParentSettingsRow &&
          other.id == this.id &&
          other.pinHash == this.pinHash &&
          other.parentLocale == this.parentLocale &&
          other.createdAt == this.createdAt &&
          other.weeklyFamilyGoal == this.weeklyFamilyGoal);
}

class ParentSettingsCompanion extends UpdateCompanion<ParentSettingsRow> {
  final Value<int> id;
  final Value<String> pinHash;
  final Value<AppLocale> parentLocale;
  final Value<int> createdAt;
  final Value<int?> weeklyFamilyGoal;
  const ParentSettingsCompanion({
    this.id = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.parentLocale = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.weeklyFamilyGoal = const Value.absent(),
  });
  ParentSettingsCompanion.insert({
    this.id = const Value.absent(),
    required String pinHash,
    required AppLocale parentLocale,
    required int createdAt,
    this.weeklyFamilyGoal = const Value.absent(),
  })  : pinHash = Value(pinHash),
        parentLocale = Value(parentLocale),
        createdAt = Value(createdAt);
  static Insertable<ParentSettingsRow> custom({
    Expression<int>? id,
    Expression<String>? pinHash,
    Expression<String>? parentLocale,
    Expression<int>? createdAt,
    Expression<int>? weeklyFamilyGoal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pinHash != null) 'pin_hash': pinHash,
      if (parentLocale != null) 'parent_locale': parentLocale,
      if (createdAt != null) 'created_at': createdAt,
      if (weeklyFamilyGoal != null) 'weekly_family_goal': weeklyFamilyGoal,
    });
  }

  ParentSettingsCompanion copyWith(
      {Value<int>? id,
      Value<String>? pinHash,
      Value<AppLocale>? parentLocale,
      Value<int>? createdAt,
      Value<int?>? weeklyFamilyGoal}) {
    return ParentSettingsCompanion(
      id: id ?? this.id,
      pinHash: pinHash ?? this.pinHash,
      parentLocale: parentLocale ?? this.parentLocale,
      createdAt: createdAt ?? this.createdAt,
      weeklyFamilyGoal: weeklyFamilyGoal ?? this.weeklyFamilyGoal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (parentLocale.present) {
      map['parent_locale'] = Variable<String>($ParentSettingsTable
          .$converterparentLocale
          .toSql(parentLocale.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (weeklyFamilyGoal.present) {
      map['weekly_family_goal'] = Variable<int>(weeklyFamilyGoal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ParentSettingsCompanion(')
          ..write('id: $id, ')
          ..write('pinHash: $pinHash, ')
          ..write('parentLocale: $parentLocale, ')
          ..write('createdAt: $createdAt, ')
          ..write('weeklyFamilyGoal: $weeklyFamilyGoal')
          ..write(')'))
        .toString();
  }
}

class $LearnerProfilesTable extends LearnerProfiles
    with TableInfo<$LearnerProfilesTable, LearnerProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearnerProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      check: () =>
          ComparableExpr(StringExpressionOperators(displayName).trim().length)
              .isBiggerThanValue(0),
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 30),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _avatarIdMeta =
      const VerificationMeta('avatarId');
  @override
  late final GeneratedColumn<String> avatarId = GeneratedColumn<String>(
      'avatar_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<AgeBand, String> ageBand =
      GeneratedColumn<String>('age_band', aliasedName, false,
              check: () => ageBand.isIn(AgeBand.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<AgeBand>($LearnerProfilesTable.$converterageBand);
  @override
  late final GeneratedColumnWithTypeConverter<LearnerRole, String> role =
      GeneratedColumn<String>('role', aliasedName, false,
              check: () => role.isIn(LearnerRole.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<LearnerRole>($LearnerProfilesTable.$converterrole);
  @override
  late final GeneratedColumnWithTypeConverter<AppLocale, String>
      learningLocale = GeneratedColumn<String>(
              'learning_locale', aliasedName, false,
              check: () => learningLocale.isIn(AppLocale.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<AppLocale>(
              $LearnerProfilesTable.$converterlearningLocale);
  @override
  late final GeneratedColumnWithTypeConverter<DecimalSeparator, String>
      decimalSeparator = GeneratedColumn<String>(
              'decimal_separator', aliasedName, false,
              check: () =>
                  decimalSeparator.isIn(DecimalSeparator.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<DecimalSeparator>(
              $LearnerProfilesTable.$converterdecimalSeparator);
  static const VerificationMeta _interestsJsonMeta =
      const VerificationMeta('interestsJson');
  @override
  late final GeneratedColumn<String> interestsJson = GeneratedColumn<String>(
      'interests_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _goalsTextMeta =
      const VerificationMeta('goalsText');
  @override
  late final GeneratedColumn<String> goalsText = GeneratedColumn<String>(
      'goals_text', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _dailyLimitMinutesMeta =
      const VerificationMeta('dailyLimitMinutes');
  @override
  late final GeneratedColumn<int> dailyLimitMinutes = GeneratedColumn<int>(
      'daily_limit_minutes', aliasedName, false,
      check: () => ComparableExpr(dailyLimitMinutes).isBetweenValues(1, 120),
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(15));
  static const VerificationMeta _ttsEnabledMeta =
      const VerificationMeta('ttsEnabled');
  @override
  late final GeneratedColumn<bool> ttsEnabled = GeneratedColumn<bool>(
      'tts_enabled', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("tts_enabled" IN (0, 1))'),
      defaultValue: const Constant(true));
  static const VerificationMeta _tutoredProfileIdsJsonMeta =
      const VerificationMeta('tutoredProfileIdsJson');
  @override
  late final GeneratedColumn<String> tutoredProfileIdsJson =
      GeneratedColumn<String>('tutored_profile_ids_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _assignedConceptIdsJsonMeta =
      const VerificationMeta('assignedConceptIdsJson');
  @override
  late final GeneratedColumn<String> assignedConceptIdsJson =
      GeneratedColumn<String>('assigned_concept_ids_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  static const VerificationMeta _weeklyClassGoalMeta =
      const VerificationMeta('weeklyClassGoal');
  @override
  late final GeneratedColumn<int> weeklyClassGoal = GeneratedColumn<int>(
      'weekly_class_goal', aliasedName, true,
      check: () => ComparableExpr(weeklyClassGoal).isBetweenValues(1, 500),
      type: DriftSqlType.int,
      requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<LearningTrack, String>
      learningTrack = GeneratedColumn<String>(
              'learning_track', aliasedName, false,
              check: () => learningTrack.isIn(LearningTrack.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('CORE'))
          .withConverter<LearningTrack>(
              $LearnerProfilesTable.$converterlearningTrack);
  @override
  List<GeneratedColumn> get $columns => [
        profileId,
        displayName,
        avatarId,
        ageBand,
        role,
        learningLocale,
        decimalSeparator,
        interestsJson,
        goalsText,
        dailyLimitMinutes,
        ttsEnabled,
        tutoredProfileIdsJson,
        createdAt,
        assignedConceptIdsJson,
        weeklyClassGoal,
        learningTrack
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learner_profiles';
  @override
  VerificationContext validateIntegrity(Insertable<LearnerProfileRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('avatar_id')) {
      context.handle(_avatarIdMeta,
          avatarId.isAcceptableOrUnknown(data['avatar_id']!, _avatarIdMeta));
    } else if (isInserting) {
      context.missing(_avatarIdMeta);
    }
    if (data.containsKey('interests_json')) {
      context.handle(
          _interestsJsonMeta,
          interestsJson.isAcceptableOrUnknown(
              data['interests_json']!, _interestsJsonMeta));
    }
    if (data.containsKey('goals_text')) {
      context.handle(_goalsTextMeta,
          goalsText.isAcceptableOrUnknown(data['goals_text']!, _goalsTextMeta));
    }
    if (data.containsKey('daily_limit_minutes')) {
      context.handle(
          _dailyLimitMinutesMeta,
          dailyLimitMinutes.isAcceptableOrUnknown(
              data['daily_limit_minutes']!, _dailyLimitMinutesMeta));
    }
    if (data.containsKey('tts_enabled')) {
      context.handle(
          _ttsEnabledMeta,
          ttsEnabled.isAcceptableOrUnknown(
              data['tts_enabled']!, _ttsEnabledMeta));
    }
    if (data.containsKey('tutored_profile_ids_json')) {
      context.handle(
          _tutoredProfileIdsJsonMeta,
          tutoredProfileIdsJson.isAcceptableOrUnknown(
              data['tutored_profile_ids_json']!, _tutoredProfileIdsJsonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('assigned_concept_ids_json')) {
      context.handle(
          _assignedConceptIdsJsonMeta,
          assignedConceptIdsJson.isAcceptableOrUnknown(
              data['assigned_concept_ids_json']!, _assignedConceptIdsJsonMeta));
    }
    if (data.containsKey('weekly_class_goal')) {
      context.handle(
          _weeklyClassGoalMeta,
          weeklyClassGoal.isAcceptableOrUnknown(
              data['weekly_class_goal']!, _weeklyClassGoalMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId};
  @override
  LearnerProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearnerProfileRow(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      avatarId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_id'])!,
      ageBand: $LearnerProfilesTable.$converterageBand.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}age_band'])!),
      role: $LearnerProfilesTable.$converterrole.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}role'])!),
      learningLocale: $LearnerProfilesTable.$converterlearningLocale.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}learning_locale'])!),
      decimalSeparator: $LearnerProfilesTable.$converterdecimalSeparator
          .fromSql(attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}decimal_separator'])!),
      interestsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}interests_json'])!,
      goalsText: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}goals_text']),
      dailyLimitMinutes: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}daily_limit_minutes'])!,
      ttsEnabled: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}tts_enabled'])!,
      tutoredProfileIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tutored_profile_ids_json'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
      assignedConceptIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}assigned_concept_ids_json'])!,
      weeklyClassGoal: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}weekly_class_goal']),
      learningTrack: $LearnerProfilesTable.$converterlearningTrack.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}learning_track'])!),
    );
  }

  @override
  $LearnerProfilesTable createAlias(String alias) {
    return $LearnerProfilesTable(attachedDatabase, alias);
  }

  static TypeConverter<AgeBand, String> $converterageBand = AgeBand.converter;
  static TypeConverter<LearnerRole, String> $converterrole =
      LearnerRole.converter;
  static TypeConverter<AppLocale, String> $converterlearningLocale =
      AppLocale.converter;
  static TypeConverter<DecimalSeparator, String> $converterdecimalSeparator =
      DecimalSeparator.converter;
  static TypeConverter<LearningTrack, String> $converterlearningTrack =
      LearningTrack.converter;
}

class LearnerProfileRow extends DataClass
    implements Insertable<LearnerProfileRow> {
  final String profileId;
  final String displayName;
  final String avatarId;
  final AgeBand ageBand;
  final LearnerRole role;
  final AppLocale learningLocale;
  final DecimalSeparator decimalSeparator;
  final String interestsJson;
  final String? goalsText;
  final int dailyLimitMinutes;
  final bool ttsEnabled;
  final String tutoredProfileIdsJson;
  final int createdAt;

  /// Concepts « À travailler » attribués par un tuteur (0 à 3, schéma 4),
  /// épinglés en tête de « Mon parcours ».
  final String assignedConceptIdsJson;

  /// Objectif de classe hebdomadaire d'un profil tuteur (activités réussies
  /// par ses apprentis) ; null = objectif par défaut (schéma 4).
  final int? weeklyClassGoal;

  /// Parcours suivi (schéma 5) : `CORE` = fil du pilote. Les sauvegardes
  /// `.omni` v1–v4 n'ont pas cette colonne et restaurent `CORE`.
  final LearningTrack learningTrack;
  const LearnerProfileRow(
      {required this.profileId,
      required this.displayName,
      required this.avatarId,
      required this.ageBand,
      required this.role,
      required this.learningLocale,
      required this.decimalSeparator,
      required this.interestsJson,
      this.goalsText,
      required this.dailyLimitMinutes,
      required this.ttsEnabled,
      required this.tutoredProfileIdsJson,
      required this.createdAt,
      required this.assignedConceptIdsJson,
      this.weeklyClassGoal,
      required this.learningTrack});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['display_name'] = Variable<String>(displayName);
    map['avatar_id'] = Variable<String>(avatarId);
    {
      map['age_band'] = Variable<String>(
          $LearnerProfilesTable.$converterageBand.toSql(ageBand));
    }
    {
      map['role'] =
          Variable<String>($LearnerProfilesTable.$converterrole.toSql(role));
    }
    {
      map['learning_locale'] = Variable<String>(
          $LearnerProfilesTable.$converterlearningLocale.toSql(learningLocale));
    }
    {
      map['decimal_separator'] = Variable<String>($LearnerProfilesTable
          .$converterdecimalSeparator
          .toSql(decimalSeparator));
    }
    map['interests_json'] = Variable<String>(interestsJson);
    if (!nullToAbsent || goalsText != null) {
      map['goals_text'] = Variable<String>(goalsText);
    }
    map['daily_limit_minutes'] = Variable<int>(dailyLimitMinutes);
    map['tts_enabled'] = Variable<bool>(ttsEnabled);
    map['tutored_profile_ids_json'] = Variable<String>(tutoredProfileIdsJson);
    map['created_at'] = Variable<int>(createdAt);
    map['assigned_concept_ids_json'] = Variable<String>(assignedConceptIdsJson);
    if (!nullToAbsent || weeklyClassGoal != null) {
      map['weekly_class_goal'] = Variable<int>(weeklyClassGoal);
    }
    {
      map['learning_track'] = Variable<String>(
          $LearnerProfilesTable.$converterlearningTrack.toSql(learningTrack));
    }
    return map;
  }

  LearnerProfilesCompanion toCompanion(bool nullToAbsent) {
    return LearnerProfilesCompanion(
      profileId: Value(profileId),
      displayName: Value(displayName),
      avatarId: Value(avatarId),
      ageBand: Value(ageBand),
      role: Value(role),
      learningLocale: Value(learningLocale),
      decimalSeparator: Value(decimalSeparator),
      interestsJson: Value(interestsJson),
      goalsText: goalsText == null && nullToAbsent
          ? const Value.absent()
          : Value(goalsText),
      dailyLimitMinutes: Value(dailyLimitMinutes),
      ttsEnabled: Value(ttsEnabled),
      tutoredProfileIdsJson: Value(tutoredProfileIdsJson),
      createdAt: Value(createdAt),
      assignedConceptIdsJson: Value(assignedConceptIdsJson),
      weeklyClassGoal: weeklyClassGoal == null && nullToAbsent
          ? const Value.absent()
          : Value(weeklyClassGoal),
      learningTrack: Value(learningTrack),
    );
  }

  factory LearnerProfileRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearnerProfileRow(
      profileId: serializer.fromJson<String>(json['profileId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      avatarId: serializer.fromJson<String>(json['avatarId']),
      ageBand: serializer.fromJson<AgeBand>(json['ageBand']),
      role: serializer.fromJson<LearnerRole>(json['role']),
      learningLocale: serializer.fromJson<AppLocale>(json['learningLocale']),
      decimalSeparator:
          serializer.fromJson<DecimalSeparator>(json['decimalSeparator']),
      interestsJson: serializer.fromJson<String>(json['interestsJson']),
      goalsText: serializer.fromJson<String?>(json['goalsText']),
      dailyLimitMinutes: serializer.fromJson<int>(json['dailyLimitMinutes']),
      ttsEnabled: serializer.fromJson<bool>(json['ttsEnabled']),
      tutoredProfileIdsJson:
          serializer.fromJson<String>(json['tutoredProfileIdsJson']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      assignedConceptIdsJson:
          serializer.fromJson<String>(json['assignedConceptIdsJson']),
      weeklyClassGoal: serializer.fromJson<int?>(json['weeklyClassGoal']),
      learningTrack: serializer.fromJson<LearningTrack>(json['learningTrack']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'displayName': serializer.toJson<String>(displayName),
      'avatarId': serializer.toJson<String>(avatarId),
      'ageBand': serializer.toJson<AgeBand>(ageBand),
      'role': serializer.toJson<LearnerRole>(role),
      'learningLocale': serializer.toJson<AppLocale>(learningLocale),
      'decimalSeparator': serializer.toJson<DecimalSeparator>(decimalSeparator),
      'interestsJson': serializer.toJson<String>(interestsJson),
      'goalsText': serializer.toJson<String?>(goalsText),
      'dailyLimitMinutes': serializer.toJson<int>(dailyLimitMinutes),
      'ttsEnabled': serializer.toJson<bool>(ttsEnabled),
      'tutoredProfileIdsJson': serializer.toJson<String>(tutoredProfileIdsJson),
      'createdAt': serializer.toJson<int>(createdAt),
      'assignedConceptIdsJson':
          serializer.toJson<String>(assignedConceptIdsJson),
      'weeklyClassGoal': serializer.toJson<int?>(weeklyClassGoal),
      'learningTrack': serializer.toJson<LearningTrack>(learningTrack),
    };
  }

  LearnerProfileRow copyWith(
          {String? profileId,
          String? displayName,
          String? avatarId,
          AgeBand? ageBand,
          LearnerRole? role,
          AppLocale? learningLocale,
          DecimalSeparator? decimalSeparator,
          String? interestsJson,
          Value<String?> goalsText = const Value.absent(),
          int? dailyLimitMinutes,
          bool? ttsEnabled,
          String? tutoredProfileIdsJson,
          int? createdAt,
          String? assignedConceptIdsJson,
          Value<int?> weeklyClassGoal = const Value.absent(),
          LearningTrack? learningTrack}) =>
      LearnerProfileRow(
        profileId: profileId ?? this.profileId,
        displayName: displayName ?? this.displayName,
        avatarId: avatarId ?? this.avatarId,
        ageBand: ageBand ?? this.ageBand,
        role: role ?? this.role,
        learningLocale: learningLocale ?? this.learningLocale,
        decimalSeparator: decimalSeparator ?? this.decimalSeparator,
        interestsJson: interestsJson ?? this.interestsJson,
        goalsText: goalsText.present ? goalsText.value : this.goalsText,
        dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
        ttsEnabled: ttsEnabled ?? this.ttsEnabled,
        tutoredProfileIdsJson:
            tutoredProfileIdsJson ?? this.tutoredProfileIdsJson,
        createdAt: createdAt ?? this.createdAt,
        assignedConceptIdsJson:
            assignedConceptIdsJson ?? this.assignedConceptIdsJson,
        weeklyClassGoal: weeklyClassGoal.present
            ? weeklyClassGoal.value
            : this.weeklyClassGoal,
        learningTrack: learningTrack ?? this.learningTrack,
      );
  LearnerProfileRow copyWithCompanion(LearnerProfilesCompanion data) {
    return LearnerProfileRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      avatarId: data.avatarId.present ? data.avatarId.value : this.avatarId,
      ageBand: data.ageBand.present ? data.ageBand.value : this.ageBand,
      role: data.role.present ? data.role.value : this.role,
      learningLocale: data.learningLocale.present
          ? data.learningLocale.value
          : this.learningLocale,
      decimalSeparator: data.decimalSeparator.present
          ? data.decimalSeparator.value
          : this.decimalSeparator,
      interestsJson: data.interestsJson.present
          ? data.interestsJson.value
          : this.interestsJson,
      goalsText: data.goalsText.present ? data.goalsText.value : this.goalsText,
      dailyLimitMinutes: data.dailyLimitMinutes.present
          ? data.dailyLimitMinutes.value
          : this.dailyLimitMinutes,
      ttsEnabled:
          data.ttsEnabled.present ? data.ttsEnabled.value : this.ttsEnabled,
      tutoredProfileIdsJson: data.tutoredProfileIdsJson.present
          ? data.tutoredProfileIdsJson.value
          : this.tutoredProfileIdsJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      assignedConceptIdsJson: data.assignedConceptIdsJson.present
          ? data.assignedConceptIdsJson.value
          : this.assignedConceptIdsJson,
      weeklyClassGoal: data.weeklyClassGoal.present
          ? data.weeklyClassGoal.value
          : this.weeklyClassGoal,
      learningTrack: data.learningTrack.present
          ? data.learningTrack.value
          : this.learningTrack,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearnerProfileRow(')
          ..write('profileId: $profileId, ')
          ..write('displayName: $displayName, ')
          ..write('avatarId: $avatarId, ')
          ..write('ageBand: $ageBand, ')
          ..write('role: $role, ')
          ..write('learningLocale: $learningLocale, ')
          ..write('decimalSeparator: $decimalSeparator, ')
          ..write('interestsJson: $interestsJson, ')
          ..write('goalsText: $goalsText, ')
          ..write('dailyLimitMinutes: $dailyLimitMinutes, ')
          ..write('ttsEnabled: $ttsEnabled, ')
          ..write('tutoredProfileIdsJson: $tutoredProfileIdsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('assignedConceptIdsJson: $assignedConceptIdsJson, ')
          ..write('weeklyClassGoal: $weeklyClassGoal, ')
          ..write('learningTrack: $learningTrack')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      profileId,
      displayName,
      avatarId,
      ageBand,
      role,
      learningLocale,
      decimalSeparator,
      interestsJson,
      goalsText,
      dailyLimitMinutes,
      ttsEnabled,
      tutoredProfileIdsJson,
      createdAt,
      assignedConceptIdsJson,
      weeklyClassGoal,
      learningTrack);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearnerProfileRow &&
          other.profileId == this.profileId &&
          other.displayName == this.displayName &&
          other.avatarId == this.avatarId &&
          other.ageBand == this.ageBand &&
          other.role == this.role &&
          other.learningLocale == this.learningLocale &&
          other.decimalSeparator == this.decimalSeparator &&
          other.interestsJson == this.interestsJson &&
          other.goalsText == this.goalsText &&
          other.dailyLimitMinutes == this.dailyLimitMinutes &&
          other.ttsEnabled == this.ttsEnabled &&
          other.tutoredProfileIdsJson == this.tutoredProfileIdsJson &&
          other.createdAt == this.createdAt &&
          other.assignedConceptIdsJson == this.assignedConceptIdsJson &&
          other.weeklyClassGoal == this.weeklyClassGoal &&
          other.learningTrack == this.learningTrack);
}

class LearnerProfilesCompanion extends UpdateCompanion<LearnerProfileRow> {
  final Value<String> profileId;
  final Value<String> displayName;
  final Value<String> avatarId;
  final Value<AgeBand> ageBand;
  final Value<LearnerRole> role;
  final Value<AppLocale> learningLocale;
  final Value<DecimalSeparator> decimalSeparator;
  final Value<String> interestsJson;
  final Value<String?> goalsText;
  final Value<int> dailyLimitMinutes;
  final Value<bool> ttsEnabled;
  final Value<String> tutoredProfileIdsJson;
  final Value<int> createdAt;
  final Value<String> assignedConceptIdsJson;
  final Value<int?> weeklyClassGoal;
  final Value<LearningTrack> learningTrack;
  final Value<int> rowid;
  const LearnerProfilesCompanion({
    this.profileId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarId = const Value.absent(),
    this.ageBand = const Value.absent(),
    this.role = const Value.absent(),
    this.learningLocale = const Value.absent(),
    this.decimalSeparator = const Value.absent(),
    this.interestsJson = const Value.absent(),
    this.goalsText = const Value.absent(),
    this.dailyLimitMinutes = const Value.absent(),
    this.ttsEnabled = const Value.absent(),
    this.tutoredProfileIdsJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.assignedConceptIdsJson = const Value.absent(),
    this.weeklyClassGoal = const Value.absent(),
    this.learningTrack = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearnerProfilesCompanion.insert({
    required String profileId,
    required String displayName,
    required String avatarId,
    required AgeBand ageBand,
    required LearnerRole role,
    required AppLocale learningLocale,
    required DecimalSeparator decimalSeparator,
    this.interestsJson = const Value.absent(),
    this.goalsText = const Value.absent(),
    this.dailyLimitMinutes = const Value.absent(),
    this.ttsEnabled = const Value.absent(),
    this.tutoredProfileIdsJson = const Value.absent(),
    required int createdAt,
    this.assignedConceptIdsJson = const Value.absent(),
    this.weeklyClassGoal = const Value.absent(),
    this.learningTrack = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        displayName = Value(displayName),
        avatarId = Value(avatarId),
        ageBand = Value(ageBand),
        role = Value(role),
        learningLocale = Value(learningLocale),
        decimalSeparator = Value(decimalSeparator),
        createdAt = Value(createdAt);
  static Insertable<LearnerProfileRow> custom({
    Expression<String>? profileId,
    Expression<String>? displayName,
    Expression<String>? avatarId,
    Expression<String>? ageBand,
    Expression<String>? role,
    Expression<String>? learningLocale,
    Expression<String>? decimalSeparator,
    Expression<String>? interestsJson,
    Expression<String>? goalsText,
    Expression<int>? dailyLimitMinutes,
    Expression<bool>? ttsEnabled,
    Expression<String>? tutoredProfileIdsJson,
    Expression<int>? createdAt,
    Expression<String>? assignedConceptIdsJson,
    Expression<int>? weeklyClassGoal,
    Expression<String>? learningTrack,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (displayName != null) 'display_name': displayName,
      if (avatarId != null) 'avatar_id': avatarId,
      if (ageBand != null) 'age_band': ageBand,
      if (role != null) 'role': role,
      if (learningLocale != null) 'learning_locale': learningLocale,
      if (decimalSeparator != null) 'decimal_separator': decimalSeparator,
      if (interestsJson != null) 'interests_json': interestsJson,
      if (goalsText != null) 'goals_text': goalsText,
      if (dailyLimitMinutes != null) 'daily_limit_minutes': dailyLimitMinutes,
      if (ttsEnabled != null) 'tts_enabled': ttsEnabled,
      if (tutoredProfileIdsJson != null)
        'tutored_profile_ids_json': tutoredProfileIdsJson,
      if (createdAt != null) 'created_at': createdAt,
      if (assignedConceptIdsJson != null)
        'assigned_concept_ids_json': assignedConceptIdsJson,
      if (weeklyClassGoal != null) 'weekly_class_goal': weeklyClassGoal,
      if (learningTrack != null) 'learning_track': learningTrack,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearnerProfilesCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? displayName,
      Value<String>? avatarId,
      Value<AgeBand>? ageBand,
      Value<LearnerRole>? role,
      Value<AppLocale>? learningLocale,
      Value<DecimalSeparator>? decimalSeparator,
      Value<String>? interestsJson,
      Value<String?>? goalsText,
      Value<int>? dailyLimitMinutes,
      Value<bool>? ttsEnabled,
      Value<String>? tutoredProfileIdsJson,
      Value<int>? createdAt,
      Value<String>? assignedConceptIdsJson,
      Value<int?>? weeklyClassGoal,
      Value<LearningTrack>? learningTrack,
      Value<int>? rowid}) {
    return LearnerProfilesCompanion(
      profileId: profileId ?? this.profileId,
      displayName: displayName ?? this.displayName,
      avatarId: avatarId ?? this.avatarId,
      ageBand: ageBand ?? this.ageBand,
      role: role ?? this.role,
      learningLocale: learningLocale ?? this.learningLocale,
      decimalSeparator: decimalSeparator ?? this.decimalSeparator,
      interestsJson: interestsJson ?? this.interestsJson,
      goalsText: goalsText ?? this.goalsText,
      dailyLimitMinutes: dailyLimitMinutes ?? this.dailyLimitMinutes,
      ttsEnabled: ttsEnabled ?? this.ttsEnabled,
      tutoredProfileIdsJson:
          tutoredProfileIdsJson ?? this.tutoredProfileIdsJson,
      createdAt: createdAt ?? this.createdAt,
      assignedConceptIdsJson:
          assignedConceptIdsJson ?? this.assignedConceptIdsJson,
      weeklyClassGoal: weeklyClassGoal ?? this.weeklyClassGoal,
      learningTrack: learningTrack ?? this.learningTrack,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarId.present) {
      map['avatar_id'] = Variable<String>(avatarId.value);
    }
    if (ageBand.present) {
      map['age_band'] = Variable<String>(
          $LearnerProfilesTable.$converterageBand.toSql(ageBand.value));
    }
    if (role.present) {
      map['role'] = Variable<String>(
          $LearnerProfilesTable.$converterrole.toSql(role.value));
    }
    if (learningLocale.present) {
      map['learning_locale'] = Variable<String>($LearnerProfilesTable
          .$converterlearningLocale
          .toSql(learningLocale.value));
    }
    if (decimalSeparator.present) {
      map['decimal_separator'] = Variable<String>($LearnerProfilesTable
          .$converterdecimalSeparator
          .toSql(decimalSeparator.value));
    }
    if (interestsJson.present) {
      map['interests_json'] = Variable<String>(interestsJson.value);
    }
    if (goalsText.present) {
      map['goals_text'] = Variable<String>(goalsText.value);
    }
    if (dailyLimitMinutes.present) {
      map['daily_limit_minutes'] = Variable<int>(dailyLimitMinutes.value);
    }
    if (ttsEnabled.present) {
      map['tts_enabled'] = Variable<bool>(ttsEnabled.value);
    }
    if (tutoredProfileIdsJson.present) {
      map['tutored_profile_ids_json'] =
          Variable<String>(tutoredProfileIdsJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (assignedConceptIdsJson.present) {
      map['assigned_concept_ids_json'] =
          Variable<String>(assignedConceptIdsJson.value);
    }
    if (weeklyClassGoal.present) {
      map['weekly_class_goal'] = Variable<int>(weeklyClassGoal.value);
    }
    if (learningTrack.present) {
      map['learning_track'] = Variable<String>($LearnerProfilesTable
          .$converterlearningTrack
          .toSql(learningTrack.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearnerProfilesCompanion(')
          ..write('profileId: $profileId, ')
          ..write('displayName: $displayName, ')
          ..write('avatarId: $avatarId, ')
          ..write('ageBand: $ageBand, ')
          ..write('role: $role, ')
          ..write('learningLocale: $learningLocale, ')
          ..write('decimalSeparator: $decimalSeparator, ')
          ..write('interestsJson: $interestsJson, ')
          ..write('goalsText: $goalsText, ')
          ..write('dailyLimitMinutes: $dailyLimitMinutes, ')
          ..write('ttsEnabled: $ttsEnabled, ')
          ..write('tutoredProfileIdsJson: $tutoredProfileIdsJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('assignedConceptIdsJson: $assignedConceptIdsJson, ')
          ..write('weeklyClassGoal: $weeklyClassGoal, ')
          ..write('learningTrack: $learningTrack, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConceptsTable extends Concepts
    with TableInfo<$ConceptsTable, ConceptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConceptsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _conceptIdMeta =
      const VerificationMeta('conceptId');
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
      'concept_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _sequenceOrderMeta =
      const VerificationMeta('sequenceOrder');
  @override
  late final GeneratedColumn<int> sequenceOrder = GeneratedColumn<int>(
      'sequence_order', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'));
  static const VerificationMeta _gradeBandMeta =
      const VerificationMeta('gradeBand');
  @override
  late final GeneratedColumn<String> gradeBand = GeneratedColumn<String>(
      'grade_band', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameI18nJsonMeta =
      const VerificationMeta('nameI18nJson');
  @override
  late final GeneratedColumn<String> nameI18nJson = GeneratedColumn<String>(
      'name_i18n_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _keyIdeaI18nJsonMeta =
      const VerificationMeta('keyIdeaI18nJson');
  @override
  late final GeneratedColumn<String> keyIdeaI18nJson = GeneratedColumn<String>(
      'key_idea_i18n_json', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _workedExampleI18nJsonMeta =
      const VerificationMeta('workedExampleI18nJson');
  @override
  late final GeneratedColumn<String> workedExampleI18nJson =
      GeneratedColumn<String>('worked_example_i18n_json', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _commonPitfallI18nJsonMeta =
      const VerificationMeta('commonPitfallI18nJson');
  @override
  late final GeneratedColumn<String> commonPitfallI18nJson =
      GeneratedColumn<String>('common_pitfall_i18n_json', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<ReviewStatus,
      String> lessonReviewStatus = GeneratedColumn<String>(
          'lesson_review_status', aliasedName, false,
          check: () => lessonReviewStatus.isIn(ReviewStatus.converter.codes),
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('draft'))
      .withConverter<ReviewStatus>($ConceptsTable.$converterlessonReviewStatus);
  @override
  late final GeneratedColumnWithTypeConverter<LearningTrack?, String>
      exclusiveTrack = GeneratedColumn<String>(
              'exclusive_track', aliasedName, true,
              check: () => exclusiveTrack.isIn(LearningTrack.dedicatedCodes),
              type: DriftSqlType.string,
              requiredDuringInsert: false)
          .withConverter<LearningTrack?>(
              $ConceptsTable.$converterexclusiveTrack);
  @override
  List<GeneratedColumn> get $columns => [
        conceptId,
        sequenceOrder,
        gradeBand,
        nameI18nJson,
        keyIdeaI18nJson,
        workedExampleI18nJson,
        commonPitfallI18nJson,
        lessonReviewStatus,
        exclusiveTrack
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'concepts';
  @override
  VerificationContext validateIntegrity(Insertable<ConceptRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('concept_id')) {
      context.handle(_conceptIdMeta,
          conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta));
    } else if (isInserting) {
      context.missing(_conceptIdMeta);
    }
    if (data.containsKey('sequence_order')) {
      context.handle(
          _sequenceOrderMeta,
          sequenceOrder.isAcceptableOrUnknown(
              data['sequence_order']!, _sequenceOrderMeta));
    } else if (isInserting) {
      context.missing(_sequenceOrderMeta);
    }
    if (data.containsKey('grade_band')) {
      context.handle(_gradeBandMeta,
          gradeBand.isAcceptableOrUnknown(data['grade_band']!, _gradeBandMeta));
    } else if (isInserting) {
      context.missing(_gradeBandMeta);
    }
    if (data.containsKey('name_i18n_json')) {
      context.handle(
          _nameI18nJsonMeta,
          nameI18nJson.isAcceptableOrUnknown(
              data['name_i18n_json']!, _nameI18nJsonMeta));
    } else if (isInserting) {
      context.missing(_nameI18nJsonMeta);
    }
    if (data.containsKey('key_idea_i18n_json')) {
      context.handle(
          _keyIdeaI18nJsonMeta,
          keyIdeaI18nJson.isAcceptableOrUnknown(
              data['key_idea_i18n_json']!, _keyIdeaI18nJsonMeta));
    }
    if (data.containsKey('worked_example_i18n_json')) {
      context.handle(
          _workedExampleI18nJsonMeta,
          workedExampleI18nJson.isAcceptableOrUnknown(
              data['worked_example_i18n_json']!, _workedExampleI18nJsonMeta));
    }
    if (data.containsKey('common_pitfall_i18n_json')) {
      context.handle(
          _commonPitfallI18nJsonMeta,
          commonPitfallI18nJson.isAcceptableOrUnknown(
              data['common_pitfall_i18n_json']!, _commonPitfallI18nJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {conceptId};
  @override
  ConceptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConceptRow(
      conceptId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_id'])!,
      sequenceOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sequence_order'])!,
      gradeBand: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}grade_band'])!,
      nameI18nJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name_i18n_json'])!,
      keyIdeaI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}key_idea_i18n_json']),
      workedExampleI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}worked_example_i18n_json']),
      commonPitfallI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}common_pitfall_i18n_json']),
      lessonReviewStatus: $ConceptsTable.$converterlessonReviewStatus.fromSql(
          attachedDatabase.typeMapping.read(DriftSqlType.string,
              data['${effectivePrefix}lesson_review_status'])!),
      exclusiveTrack: $ConceptsTable.$converterexclusiveTrack.fromSql(
          attachedDatabase.typeMapping.read(
              DriftSqlType.string, data['${effectivePrefix}exclusive_track'])),
    );
  }

  @override
  $ConceptsTable createAlias(String alias) {
    return $ConceptsTable(attachedDatabase, alias);
  }

  static TypeConverter<ReviewStatus, String> $converterlessonReviewStatus =
      ReviewStatus.converter;
  static TypeConverter<LearningTrack?, String?> $converterexclusiveTrack =
      const NullAwareTypeConverter.wrap(LearningTrack.converter);
}

class ConceptRow extends DataClass implements Insertable<ConceptRow> {
  final String conceptId;
  final int sequenceOrder;
  final String gradeBand;
  final String nameI18nJson;

  /// `{"text": {en, fr, es?}, "analogy": {en, fr, es?}}`.
  final String? keyIdeaI18nJson;

  /// `{"problem": {…}, "steps": [{"text": {…}, "tex"?: "…"}]}` (3–4 étapes).
  final String? workedExampleI18nJson;

  /// `{"mistake": {…}, "fix": {…}, "wrongTex"?, "rightTex"?}`.
  final String? commonPitfallI18nJson;

  /// Relecture de la leçon, indépendante de celle des items : en release,
  /// seule une leçon `signed` est montrée.
  final ReviewStatus lessonReviewStatus;

  /// Parcours auquel le concept est réservé (schéma 5) ; null = concept du
  /// fil principal. Un concept réservé n'apparaît jamais dans le parcours,
  /// le positionnement ni les tests du fil principal.
  final LearningTrack? exclusiveTrack;
  const ConceptRow(
      {required this.conceptId,
      required this.sequenceOrder,
      required this.gradeBand,
      required this.nameI18nJson,
      this.keyIdeaI18nJson,
      this.workedExampleI18nJson,
      this.commonPitfallI18nJson,
      required this.lessonReviewStatus,
      this.exclusiveTrack});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['concept_id'] = Variable<String>(conceptId);
    map['sequence_order'] = Variable<int>(sequenceOrder);
    map['grade_band'] = Variable<String>(gradeBand);
    map['name_i18n_json'] = Variable<String>(nameI18nJson);
    if (!nullToAbsent || keyIdeaI18nJson != null) {
      map['key_idea_i18n_json'] = Variable<String>(keyIdeaI18nJson);
    }
    if (!nullToAbsent || workedExampleI18nJson != null) {
      map['worked_example_i18n_json'] = Variable<String>(workedExampleI18nJson);
    }
    if (!nullToAbsent || commonPitfallI18nJson != null) {
      map['common_pitfall_i18n_json'] = Variable<String>(commonPitfallI18nJson);
    }
    {
      map['lesson_review_status'] = Variable<String>($ConceptsTable
          .$converterlessonReviewStatus
          .toSql(lessonReviewStatus));
    }
    if (!nullToAbsent || exclusiveTrack != null) {
      map['exclusive_track'] = Variable<String>(
          $ConceptsTable.$converterexclusiveTrack.toSql(exclusiveTrack));
    }
    return map;
  }

  ConceptsCompanion toCompanion(bool nullToAbsent) {
    return ConceptsCompanion(
      conceptId: Value(conceptId),
      sequenceOrder: Value(sequenceOrder),
      gradeBand: Value(gradeBand),
      nameI18nJson: Value(nameI18nJson),
      keyIdeaI18nJson: keyIdeaI18nJson == null && nullToAbsent
          ? const Value.absent()
          : Value(keyIdeaI18nJson),
      workedExampleI18nJson: workedExampleI18nJson == null && nullToAbsent
          ? const Value.absent()
          : Value(workedExampleI18nJson),
      commonPitfallI18nJson: commonPitfallI18nJson == null && nullToAbsent
          ? const Value.absent()
          : Value(commonPitfallI18nJson),
      lessonReviewStatus: Value(lessonReviewStatus),
      exclusiveTrack: exclusiveTrack == null && nullToAbsent
          ? const Value.absent()
          : Value(exclusiveTrack),
    );
  }

  factory ConceptRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConceptRow(
      conceptId: serializer.fromJson<String>(json['conceptId']),
      sequenceOrder: serializer.fromJson<int>(json['sequenceOrder']),
      gradeBand: serializer.fromJson<String>(json['gradeBand']),
      nameI18nJson: serializer.fromJson<String>(json['nameI18nJson']),
      keyIdeaI18nJson: serializer.fromJson<String?>(json['keyIdeaI18nJson']),
      workedExampleI18nJson:
          serializer.fromJson<String?>(json['workedExampleI18nJson']),
      commonPitfallI18nJson:
          serializer.fromJson<String?>(json['commonPitfallI18nJson']),
      lessonReviewStatus:
          serializer.fromJson<ReviewStatus>(json['lessonReviewStatus']),
      exclusiveTrack:
          serializer.fromJson<LearningTrack?>(json['exclusiveTrack']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'conceptId': serializer.toJson<String>(conceptId),
      'sequenceOrder': serializer.toJson<int>(sequenceOrder),
      'gradeBand': serializer.toJson<String>(gradeBand),
      'nameI18nJson': serializer.toJson<String>(nameI18nJson),
      'keyIdeaI18nJson': serializer.toJson<String?>(keyIdeaI18nJson),
      'workedExampleI18nJson':
          serializer.toJson<String?>(workedExampleI18nJson),
      'commonPitfallI18nJson':
          serializer.toJson<String?>(commonPitfallI18nJson),
      'lessonReviewStatus': serializer.toJson<ReviewStatus>(lessonReviewStatus),
      'exclusiveTrack': serializer.toJson<LearningTrack?>(exclusiveTrack),
    };
  }

  ConceptRow copyWith(
          {String? conceptId,
          int? sequenceOrder,
          String? gradeBand,
          String? nameI18nJson,
          Value<String?> keyIdeaI18nJson = const Value.absent(),
          Value<String?> workedExampleI18nJson = const Value.absent(),
          Value<String?> commonPitfallI18nJson = const Value.absent(),
          ReviewStatus? lessonReviewStatus,
          Value<LearningTrack?> exclusiveTrack = const Value.absent()}) =>
      ConceptRow(
        conceptId: conceptId ?? this.conceptId,
        sequenceOrder: sequenceOrder ?? this.sequenceOrder,
        gradeBand: gradeBand ?? this.gradeBand,
        nameI18nJson: nameI18nJson ?? this.nameI18nJson,
        keyIdeaI18nJson: keyIdeaI18nJson.present
            ? keyIdeaI18nJson.value
            : this.keyIdeaI18nJson,
        workedExampleI18nJson: workedExampleI18nJson.present
            ? workedExampleI18nJson.value
            : this.workedExampleI18nJson,
        commonPitfallI18nJson: commonPitfallI18nJson.present
            ? commonPitfallI18nJson.value
            : this.commonPitfallI18nJson,
        lessonReviewStatus: lessonReviewStatus ?? this.lessonReviewStatus,
        exclusiveTrack:
            exclusiveTrack.present ? exclusiveTrack.value : this.exclusiveTrack,
      );
  ConceptRow copyWithCompanion(ConceptsCompanion data) {
    return ConceptRow(
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      sequenceOrder: data.sequenceOrder.present
          ? data.sequenceOrder.value
          : this.sequenceOrder,
      gradeBand: data.gradeBand.present ? data.gradeBand.value : this.gradeBand,
      nameI18nJson: data.nameI18nJson.present
          ? data.nameI18nJson.value
          : this.nameI18nJson,
      keyIdeaI18nJson: data.keyIdeaI18nJson.present
          ? data.keyIdeaI18nJson.value
          : this.keyIdeaI18nJson,
      workedExampleI18nJson: data.workedExampleI18nJson.present
          ? data.workedExampleI18nJson.value
          : this.workedExampleI18nJson,
      commonPitfallI18nJson: data.commonPitfallI18nJson.present
          ? data.commonPitfallI18nJson.value
          : this.commonPitfallI18nJson,
      lessonReviewStatus: data.lessonReviewStatus.present
          ? data.lessonReviewStatus.value
          : this.lessonReviewStatus,
      exclusiveTrack: data.exclusiveTrack.present
          ? data.exclusiveTrack.value
          : this.exclusiveTrack,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConceptRow(')
          ..write('conceptId: $conceptId, ')
          ..write('sequenceOrder: $sequenceOrder, ')
          ..write('gradeBand: $gradeBand, ')
          ..write('nameI18nJson: $nameI18nJson, ')
          ..write('keyIdeaI18nJson: $keyIdeaI18nJson, ')
          ..write('workedExampleI18nJson: $workedExampleI18nJson, ')
          ..write('commonPitfallI18nJson: $commonPitfallI18nJson, ')
          ..write('lessonReviewStatus: $lessonReviewStatus, ')
          ..write('exclusiveTrack: $exclusiveTrack')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      conceptId,
      sequenceOrder,
      gradeBand,
      nameI18nJson,
      keyIdeaI18nJson,
      workedExampleI18nJson,
      commonPitfallI18nJson,
      lessonReviewStatus,
      exclusiveTrack);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConceptRow &&
          other.conceptId == this.conceptId &&
          other.sequenceOrder == this.sequenceOrder &&
          other.gradeBand == this.gradeBand &&
          other.nameI18nJson == this.nameI18nJson &&
          other.keyIdeaI18nJson == this.keyIdeaI18nJson &&
          other.workedExampleI18nJson == this.workedExampleI18nJson &&
          other.commonPitfallI18nJson == this.commonPitfallI18nJson &&
          other.lessonReviewStatus == this.lessonReviewStatus &&
          other.exclusiveTrack == this.exclusiveTrack);
}

class ConceptsCompanion extends UpdateCompanion<ConceptRow> {
  final Value<String> conceptId;
  final Value<int> sequenceOrder;
  final Value<String> gradeBand;
  final Value<String> nameI18nJson;
  final Value<String?> keyIdeaI18nJson;
  final Value<String?> workedExampleI18nJson;
  final Value<String?> commonPitfallI18nJson;
  final Value<ReviewStatus> lessonReviewStatus;
  final Value<LearningTrack?> exclusiveTrack;
  final Value<int> rowid;
  const ConceptsCompanion({
    this.conceptId = const Value.absent(),
    this.sequenceOrder = const Value.absent(),
    this.gradeBand = const Value.absent(),
    this.nameI18nJson = const Value.absent(),
    this.keyIdeaI18nJson = const Value.absent(),
    this.workedExampleI18nJson = const Value.absent(),
    this.commonPitfallI18nJson = const Value.absent(),
    this.lessonReviewStatus = const Value.absent(),
    this.exclusiveTrack = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConceptsCompanion.insert({
    required String conceptId,
    required int sequenceOrder,
    required String gradeBand,
    required String nameI18nJson,
    this.keyIdeaI18nJson = const Value.absent(),
    this.workedExampleI18nJson = const Value.absent(),
    this.commonPitfallI18nJson = const Value.absent(),
    this.lessonReviewStatus = const Value.absent(),
    this.exclusiveTrack = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : conceptId = Value(conceptId),
        sequenceOrder = Value(sequenceOrder),
        gradeBand = Value(gradeBand),
        nameI18nJson = Value(nameI18nJson);
  static Insertable<ConceptRow> custom({
    Expression<String>? conceptId,
    Expression<int>? sequenceOrder,
    Expression<String>? gradeBand,
    Expression<String>? nameI18nJson,
    Expression<String>? keyIdeaI18nJson,
    Expression<String>? workedExampleI18nJson,
    Expression<String>? commonPitfallI18nJson,
    Expression<String>? lessonReviewStatus,
    Expression<String>? exclusiveTrack,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (conceptId != null) 'concept_id': conceptId,
      if (sequenceOrder != null) 'sequence_order': sequenceOrder,
      if (gradeBand != null) 'grade_band': gradeBand,
      if (nameI18nJson != null) 'name_i18n_json': nameI18nJson,
      if (keyIdeaI18nJson != null) 'key_idea_i18n_json': keyIdeaI18nJson,
      if (workedExampleI18nJson != null)
        'worked_example_i18n_json': workedExampleI18nJson,
      if (commonPitfallI18nJson != null)
        'common_pitfall_i18n_json': commonPitfallI18nJson,
      if (lessonReviewStatus != null)
        'lesson_review_status': lessonReviewStatus,
      if (exclusiveTrack != null) 'exclusive_track': exclusiveTrack,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConceptsCompanion copyWith(
      {Value<String>? conceptId,
      Value<int>? sequenceOrder,
      Value<String>? gradeBand,
      Value<String>? nameI18nJson,
      Value<String?>? keyIdeaI18nJson,
      Value<String?>? workedExampleI18nJson,
      Value<String?>? commonPitfallI18nJson,
      Value<ReviewStatus>? lessonReviewStatus,
      Value<LearningTrack?>? exclusiveTrack,
      Value<int>? rowid}) {
    return ConceptsCompanion(
      conceptId: conceptId ?? this.conceptId,
      sequenceOrder: sequenceOrder ?? this.sequenceOrder,
      gradeBand: gradeBand ?? this.gradeBand,
      nameI18nJson: nameI18nJson ?? this.nameI18nJson,
      keyIdeaI18nJson: keyIdeaI18nJson ?? this.keyIdeaI18nJson,
      workedExampleI18nJson:
          workedExampleI18nJson ?? this.workedExampleI18nJson,
      commonPitfallI18nJson:
          commonPitfallI18nJson ?? this.commonPitfallI18nJson,
      lessonReviewStatus: lessonReviewStatus ?? this.lessonReviewStatus,
      exclusiveTrack: exclusiveTrack ?? this.exclusiveTrack,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (sequenceOrder.present) {
      map['sequence_order'] = Variable<int>(sequenceOrder.value);
    }
    if (gradeBand.present) {
      map['grade_band'] = Variable<String>(gradeBand.value);
    }
    if (nameI18nJson.present) {
      map['name_i18n_json'] = Variable<String>(nameI18nJson.value);
    }
    if (keyIdeaI18nJson.present) {
      map['key_idea_i18n_json'] = Variable<String>(keyIdeaI18nJson.value);
    }
    if (workedExampleI18nJson.present) {
      map['worked_example_i18n_json'] =
          Variable<String>(workedExampleI18nJson.value);
    }
    if (commonPitfallI18nJson.present) {
      map['common_pitfall_i18n_json'] =
          Variable<String>(commonPitfallI18nJson.value);
    }
    if (lessonReviewStatus.present) {
      map['lesson_review_status'] = Variable<String>($ConceptsTable
          .$converterlessonReviewStatus
          .toSql(lessonReviewStatus.value));
    }
    if (exclusiveTrack.present) {
      map['exclusive_track'] = Variable<String>(
          $ConceptsTable.$converterexclusiveTrack.toSql(exclusiveTrack.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConceptsCompanion(')
          ..write('conceptId: $conceptId, ')
          ..write('sequenceOrder: $sequenceOrder, ')
          ..write('gradeBand: $gradeBand, ')
          ..write('nameI18nJson: $nameI18nJson, ')
          ..write('keyIdeaI18nJson: $keyIdeaI18nJson, ')
          ..write('workedExampleI18nJson: $workedExampleI18nJson, ')
          ..write('commonPitfallI18nJson: $commonPitfallI18nJson, ')
          ..write('lessonReviewStatus: $lessonReviewStatus, ')
          ..write('exclusiveTrack: $exclusiveTrack, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrackConceptsTable extends TrackConcepts
    with TableInfo<$TrackConceptsTable, TrackConceptRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrackConceptsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<LearningTrack, String> trackId =
      GeneratedColumn<String>('track_id', aliasedName, false,
              check: () => trackId.isIn(LearningTrack.dedicatedCodes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<LearningTrack>($TrackConceptsTable.$convertertrackId);
  static const VerificationMeta _conceptIdMeta =
      const VerificationMeta('conceptId');
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
      'concept_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES concepts (concept_id) ON DELETE CASCADE'));
  static const VerificationMeta _sequenceOrderMeta =
      const VerificationMeta('sequenceOrder');
  @override
  late final GeneratedColumn<int> sequenceOrder = GeneratedColumn<int>(
      'sequence_order', aliasedName, false,
      check: () => ComparableExpr(sequenceOrder).isBiggerOrEqualValue(0),
      type: DriftSqlType.int,
      requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [trackId, conceptId, sequenceOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'track_concepts';
  @override
  VerificationContext validateIntegrity(Insertable<TrackConceptRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('concept_id')) {
      context.handle(_conceptIdMeta,
          conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta));
    } else if (isInserting) {
      context.missing(_conceptIdMeta);
    }
    if (data.containsKey('sequence_order')) {
      context.handle(
          _sequenceOrderMeta,
          sequenceOrder.isAcceptableOrUnknown(
              data['sequence_order']!, _sequenceOrderMeta));
    } else if (isInserting) {
      context.missing(_sequenceOrderMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {trackId, conceptId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {trackId, sequenceOrder},
      ];
  @override
  TrackConceptRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrackConceptRow(
      trackId: $TrackConceptsTable.$convertertrackId.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}track_id'])!),
      conceptId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_id'])!,
      sequenceOrder: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sequence_order'])!,
    );
  }

  @override
  $TrackConceptsTable createAlias(String alias) {
    return $TrackConceptsTable(attachedDatabase, alias);
  }

  static TypeConverter<LearningTrack, String> $convertertrackId =
      LearningTrack.converter;
}

class TrackConceptRow extends DataClass implements Insertable<TrackConceptRow> {
  final LearningTrack trackId;
  final String conceptId;
  final int sequenceOrder;
  const TrackConceptRow(
      {required this.trackId,
      required this.conceptId,
      required this.sequenceOrder});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['track_id'] = Variable<String>(
          $TrackConceptsTable.$convertertrackId.toSql(trackId));
    }
    map['concept_id'] = Variable<String>(conceptId);
    map['sequence_order'] = Variable<int>(sequenceOrder);
    return map;
  }

  TrackConceptsCompanion toCompanion(bool nullToAbsent) {
    return TrackConceptsCompanion(
      trackId: Value(trackId),
      conceptId: Value(conceptId),
      sequenceOrder: Value(sequenceOrder),
    );
  }

  factory TrackConceptRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrackConceptRow(
      trackId: serializer.fromJson<LearningTrack>(json['trackId']),
      conceptId: serializer.fromJson<String>(json['conceptId']),
      sequenceOrder: serializer.fromJson<int>(json['sequenceOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'trackId': serializer.toJson<LearningTrack>(trackId),
      'conceptId': serializer.toJson<String>(conceptId),
      'sequenceOrder': serializer.toJson<int>(sequenceOrder),
    };
  }

  TrackConceptRow copyWith(
          {LearningTrack? trackId, String? conceptId, int? sequenceOrder}) =>
      TrackConceptRow(
        trackId: trackId ?? this.trackId,
        conceptId: conceptId ?? this.conceptId,
        sequenceOrder: sequenceOrder ?? this.sequenceOrder,
      );
  TrackConceptRow copyWithCompanion(TrackConceptsCompanion data) {
    return TrackConceptRow(
      trackId: data.trackId.present ? data.trackId.value : this.trackId,
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      sequenceOrder: data.sequenceOrder.present
          ? data.sequenceOrder.value
          : this.sequenceOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrackConceptRow(')
          ..write('trackId: $trackId, ')
          ..write('conceptId: $conceptId, ')
          ..write('sequenceOrder: $sequenceOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(trackId, conceptId, sequenceOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrackConceptRow &&
          other.trackId == this.trackId &&
          other.conceptId == this.conceptId &&
          other.sequenceOrder == this.sequenceOrder);
}

class TrackConceptsCompanion extends UpdateCompanion<TrackConceptRow> {
  final Value<LearningTrack> trackId;
  final Value<String> conceptId;
  final Value<int> sequenceOrder;
  final Value<int> rowid;
  const TrackConceptsCompanion({
    this.trackId = const Value.absent(),
    this.conceptId = const Value.absent(),
    this.sequenceOrder = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrackConceptsCompanion.insert({
    required LearningTrack trackId,
    required String conceptId,
    required int sequenceOrder,
    this.rowid = const Value.absent(),
  })  : trackId = Value(trackId),
        conceptId = Value(conceptId),
        sequenceOrder = Value(sequenceOrder);
  static Insertable<TrackConceptRow> custom({
    Expression<String>? trackId,
    Expression<String>? conceptId,
    Expression<int>? sequenceOrder,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (trackId != null) 'track_id': trackId,
      if (conceptId != null) 'concept_id': conceptId,
      if (sequenceOrder != null) 'sequence_order': sequenceOrder,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrackConceptsCompanion copyWith(
      {Value<LearningTrack>? trackId,
      Value<String>? conceptId,
      Value<int>? sequenceOrder,
      Value<int>? rowid}) {
    return TrackConceptsCompanion(
      trackId: trackId ?? this.trackId,
      conceptId: conceptId ?? this.conceptId,
      sequenceOrder: sequenceOrder ?? this.sequenceOrder,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (trackId.present) {
      map['track_id'] = Variable<String>(
          $TrackConceptsTable.$convertertrackId.toSql(trackId.value));
    }
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (sequenceOrder.present) {
      map['sequence_order'] = Variable<int>(sequenceOrder.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrackConceptsCompanion(')
          ..write('trackId: $trackId, ')
          ..write('conceptId: $conceptId, ')
          ..write('sequenceOrder: $sequenceOrder, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConceptDependenciesTable extends ConceptDependencies
    with TableInfo<$ConceptDependenciesTable, ConceptDependencyRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConceptDependenciesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _conceptIdMeta =
      const VerificationMeta('conceptId');
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
      'concept_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES concepts (concept_id) ON DELETE CASCADE'));
  static const VerificationMeta _prerequisiteConceptIdMeta =
      const VerificationMeta('prerequisiteConceptId');
  @override
  late final GeneratedColumn<String> prerequisiteConceptId =
      GeneratedColumn<String>('prerequisite_concept_id', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: true,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES concepts (concept_id) ON DELETE CASCADE'));
  @override
  List<GeneratedColumn> get $columns => [conceptId, prerequisiteConceptId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'concept_dependencies';
  @override
  VerificationContext validateIntegrity(
      Insertable<ConceptDependencyRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('concept_id')) {
      context.handle(_conceptIdMeta,
          conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta));
    } else if (isInserting) {
      context.missing(_conceptIdMeta);
    }
    if (data.containsKey('prerequisite_concept_id')) {
      context.handle(
          _prerequisiteConceptIdMeta,
          prerequisiteConceptId.isAcceptableOrUnknown(
              data['prerequisite_concept_id']!, _prerequisiteConceptIdMeta));
    } else if (isInserting) {
      context.missing(_prerequisiteConceptIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {conceptId, prerequisiteConceptId};
  @override
  ConceptDependencyRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConceptDependencyRow(
      conceptId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_id'])!,
      prerequisiteConceptId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}prerequisite_concept_id'])!,
    );
  }

  @override
  $ConceptDependenciesTable createAlias(String alias) {
    return $ConceptDependenciesTable(attachedDatabase, alias);
  }
}

class ConceptDependencyRow extends DataClass
    implements Insertable<ConceptDependencyRow> {
  final String conceptId;
  final String prerequisiteConceptId;
  const ConceptDependencyRow(
      {required this.conceptId, required this.prerequisiteConceptId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['concept_id'] = Variable<String>(conceptId);
    map['prerequisite_concept_id'] = Variable<String>(prerequisiteConceptId);
    return map;
  }

  ConceptDependenciesCompanion toCompanion(bool nullToAbsent) {
    return ConceptDependenciesCompanion(
      conceptId: Value(conceptId),
      prerequisiteConceptId: Value(prerequisiteConceptId),
    );
  }

  factory ConceptDependencyRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConceptDependencyRow(
      conceptId: serializer.fromJson<String>(json['conceptId']),
      prerequisiteConceptId:
          serializer.fromJson<String>(json['prerequisiteConceptId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'conceptId': serializer.toJson<String>(conceptId),
      'prerequisiteConceptId': serializer.toJson<String>(prerequisiteConceptId),
    };
  }

  ConceptDependencyRow copyWith(
          {String? conceptId, String? prerequisiteConceptId}) =>
      ConceptDependencyRow(
        conceptId: conceptId ?? this.conceptId,
        prerequisiteConceptId:
            prerequisiteConceptId ?? this.prerequisiteConceptId,
      );
  ConceptDependencyRow copyWithCompanion(ConceptDependenciesCompanion data) {
    return ConceptDependencyRow(
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      prerequisiteConceptId: data.prerequisiteConceptId.present
          ? data.prerequisiteConceptId.value
          : this.prerequisiteConceptId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConceptDependencyRow(')
          ..write('conceptId: $conceptId, ')
          ..write('prerequisiteConceptId: $prerequisiteConceptId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(conceptId, prerequisiteConceptId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConceptDependencyRow &&
          other.conceptId == this.conceptId &&
          other.prerequisiteConceptId == this.prerequisiteConceptId);
}

class ConceptDependenciesCompanion
    extends UpdateCompanion<ConceptDependencyRow> {
  final Value<String> conceptId;
  final Value<String> prerequisiteConceptId;
  final Value<int> rowid;
  const ConceptDependenciesCompanion({
    this.conceptId = const Value.absent(),
    this.prerequisiteConceptId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ConceptDependenciesCompanion.insert({
    required String conceptId,
    required String prerequisiteConceptId,
    this.rowid = const Value.absent(),
  })  : conceptId = Value(conceptId),
        prerequisiteConceptId = Value(prerequisiteConceptId);
  static Insertable<ConceptDependencyRow> custom({
    Expression<String>? conceptId,
    Expression<String>? prerequisiteConceptId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (conceptId != null) 'concept_id': conceptId,
      if (prerequisiteConceptId != null)
        'prerequisite_concept_id': prerequisiteConceptId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ConceptDependenciesCompanion copyWith(
      {Value<String>? conceptId,
      Value<String>? prerequisiteConceptId,
      Value<int>? rowid}) {
    return ConceptDependenciesCompanion(
      conceptId: conceptId ?? this.conceptId,
      prerequisiteConceptId:
          prerequisiteConceptId ?? this.prerequisiteConceptId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (prerequisiteConceptId.present) {
      map['prerequisite_concept_id'] =
          Variable<String>(prerequisiteConceptId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConceptDependenciesCompanion(')
          ..write('conceptId: $conceptId, ')
          ..write('prerequisiteConceptId: $prerequisiteConceptId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItemsTable extends Items with TableInfo<$ItemsTable, ItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
      'item_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _conceptIdMeta =
      const VerificationMeta('conceptId');
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
      'concept_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES concepts (concept_id) ON DELETE CASCADE'));
  @override
  late final GeneratedColumnWithTypeConverter<ItemTemplate, String> template =
      GeneratedColumn<String>('template', aliasedName, false,
              check: () => template.isIn(ItemTemplate.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<ItemTemplate>($ItemsTable.$convertertemplate);
  @override
  late final GeneratedColumnWithTypeConverter<ItemPurpose, String> itemPurpose =
      GeneratedColumn<String>('item_purpose', aliasedName, false,
              check: () => itemPurpose.isIn(ItemPurpose.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<ItemPurpose>($ItemsTable.$converteritemPurpose);
  static const VerificationMeta _promptI18nJsonMeta =
      const VerificationMeta('promptI18nJson');
  @override
  late final GeneratedColumn<String> promptI18nJson = GeneratedColumn<String>(
      'prompt_i18n_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _glossaryIdsJsonMeta =
      const VerificationMeta('glossaryIdsJson');
  @override
  late final GeneratedColumn<String> glossaryIdsJson = GeneratedColumn<String>(
      'glossary_ids_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _paramsJsonMeta =
      const VerificationMeta('paramsJson');
  @override
  late final GeneratedColumn<String> paramsJson = GeneratedColumn<String>(
      'params_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('{}'));
  static const VerificationMeta _answerJsonMeta =
      const VerificationMeta('answerJson');
  @override
  late final GeneratedColumn<String> answerJson = GeneratedColumn<String>(
      'answer_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<LicenseType, String> licenseType =
      GeneratedColumn<String>('license_type', aliasedName, false,
              check: () => licenseType.isIn(LicenseType.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<LicenseType>($ItemsTable.$converterlicenseType);
  static const VerificationMeta _sourceReferenceMeta =
      const VerificationMeta('sourceReference');
  @override
  late final GeneratedColumn<String> sourceReference = GeneratedColumn<String>(
      'source_reference', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<ReviewStatus, String>
      reviewStatus = GeneratedColumn<String>(
              'review_status', aliasedName, false,
              check: () => reviewStatus.isIn(ReviewStatus.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: false,
              defaultValue: const Constant('draft'))
          .withConverter<ReviewStatus>($ItemsTable.$converterreviewStatus);
  @override
  List<GeneratedColumn> get $columns => [
        itemId,
        conceptId,
        template,
        itemPurpose,
        promptI18nJson,
        glossaryIdsJson,
        paramsJson,
        answerJson,
        licenseType,
        sourceReference,
        reviewStatus
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'items';
  @override
  VerificationContext validateIntegrity(Insertable<ItemRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('concept_id')) {
      context.handle(_conceptIdMeta,
          conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta));
    } else if (isInserting) {
      context.missing(_conceptIdMeta);
    }
    if (data.containsKey('prompt_i18n_json')) {
      context.handle(
          _promptI18nJsonMeta,
          promptI18nJson.isAcceptableOrUnknown(
              data['prompt_i18n_json']!, _promptI18nJsonMeta));
    } else if (isInserting) {
      context.missing(_promptI18nJsonMeta);
    }
    if (data.containsKey('glossary_ids_json')) {
      context.handle(
          _glossaryIdsJsonMeta,
          glossaryIdsJson.isAcceptableOrUnknown(
              data['glossary_ids_json']!, _glossaryIdsJsonMeta));
    }
    if (data.containsKey('params_json')) {
      context.handle(
          _paramsJsonMeta,
          paramsJson.isAcceptableOrUnknown(
              data['params_json']!, _paramsJsonMeta));
    }
    if (data.containsKey('answer_json')) {
      context.handle(
          _answerJsonMeta,
          answerJson.isAcceptableOrUnknown(
              data['answer_json']!, _answerJsonMeta));
    } else if (isInserting) {
      context.missing(_answerJsonMeta);
    }
    if (data.containsKey('source_reference')) {
      context.handle(
          _sourceReferenceMeta,
          sourceReference.isAcceptableOrUnknown(
              data['source_reference']!, _sourceReferenceMeta));
    } else if (isInserting) {
      context.missing(_sourceReferenceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId};
  @override
  ItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemRow(
      itemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_id'])!,
      conceptId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_id'])!,
      template: $ItemsTable.$convertertemplate.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}template'])!),
      itemPurpose: $ItemsTable.$converteritemPurpose.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_purpose'])!),
      promptI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}prompt_i18n_json'])!,
      glossaryIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}glossary_ids_json'])!,
      paramsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}params_json'])!,
      answerJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}answer_json'])!,
      licenseType: $ItemsTable.$converterlicenseType.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}license_type'])!),
      sourceReference: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}source_reference'])!,
      reviewStatus: $ItemsTable.$converterreviewStatus.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}review_status'])!),
    );
  }

  @override
  $ItemsTable createAlias(String alias) {
    return $ItemsTable(attachedDatabase, alias);
  }

  static TypeConverter<ItemTemplate, String> $convertertemplate =
      ItemTemplate.converter;
  static TypeConverter<ItemPurpose, String> $converteritemPurpose =
      ItemPurpose.converter;
  static TypeConverter<LicenseType, String> $converterlicenseType =
      LicenseType.converter;
  static TypeConverter<ReviewStatus, String> $converterreviewStatus =
      ReviewStatus.converter;
}

class ItemRow extends DataClass implements Insertable<ItemRow> {
  final String itemId;
  final String conceptId;
  final ItemTemplate template;
  final ItemPurpose itemPurpose;
  final String promptI18nJson;
  final String glossaryIdsJson;
  final String paramsJson;
  final String answerJson;

  /// Seules les licences compatibles sont acceptées : `CC_BY_SA`,
  /// `CC_BY_NC_SA` et `CC_BY_NC` sont rejetées par cette contrainte.
  final LicenseType licenseType;
  final String sourceReference;
  final ReviewStatus reviewStatus;
  const ItemRow(
      {required this.itemId,
      required this.conceptId,
      required this.template,
      required this.itemPurpose,
      required this.promptI18nJson,
      required this.glossaryIdsJson,
      required this.paramsJson,
      required this.answerJson,
      required this.licenseType,
      required this.sourceReference,
      required this.reviewStatus});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['item_id'] = Variable<String>(itemId);
    map['concept_id'] = Variable<String>(conceptId);
    {
      map['template'] =
          Variable<String>($ItemsTable.$convertertemplate.toSql(template));
    }
    {
      map['item_purpose'] = Variable<String>(
          $ItemsTable.$converteritemPurpose.toSql(itemPurpose));
    }
    map['prompt_i18n_json'] = Variable<String>(promptI18nJson);
    map['glossary_ids_json'] = Variable<String>(glossaryIdsJson);
    map['params_json'] = Variable<String>(paramsJson);
    map['answer_json'] = Variable<String>(answerJson);
    {
      map['license_type'] = Variable<String>(
          $ItemsTable.$converterlicenseType.toSql(licenseType));
    }
    map['source_reference'] = Variable<String>(sourceReference);
    {
      map['review_status'] = Variable<String>(
          $ItemsTable.$converterreviewStatus.toSql(reviewStatus));
    }
    return map;
  }

  ItemsCompanion toCompanion(bool nullToAbsent) {
    return ItemsCompanion(
      itemId: Value(itemId),
      conceptId: Value(conceptId),
      template: Value(template),
      itemPurpose: Value(itemPurpose),
      promptI18nJson: Value(promptI18nJson),
      glossaryIdsJson: Value(glossaryIdsJson),
      paramsJson: Value(paramsJson),
      answerJson: Value(answerJson),
      licenseType: Value(licenseType),
      sourceReference: Value(sourceReference),
      reviewStatus: Value(reviewStatus),
    );
  }

  factory ItemRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemRow(
      itemId: serializer.fromJson<String>(json['itemId']),
      conceptId: serializer.fromJson<String>(json['conceptId']),
      template: serializer.fromJson<ItemTemplate>(json['template']),
      itemPurpose: serializer.fromJson<ItemPurpose>(json['itemPurpose']),
      promptI18nJson: serializer.fromJson<String>(json['promptI18nJson']),
      glossaryIdsJson: serializer.fromJson<String>(json['glossaryIdsJson']),
      paramsJson: serializer.fromJson<String>(json['paramsJson']),
      answerJson: serializer.fromJson<String>(json['answerJson']),
      licenseType: serializer.fromJson<LicenseType>(json['licenseType']),
      sourceReference: serializer.fromJson<String>(json['sourceReference']),
      reviewStatus: serializer.fromJson<ReviewStatus>(json['reviewStatus']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'itemId': serializer.toJson<String>(itemId),
      'conceptId': serializer.toJson<String>(conceptId),
      'template': serializer.toJson<ItemTemplate>(template),
      'itemPurpose': serializer.toJson<ItemPurpose>(itemPurpose),
      'promptI18nJson': serializer.toJson<String>(promptI18nJson),
      'glossaryIdsJson': serializer.toJson<String>(glossaryIdsJson),
      'paramsJson': serializer.toJson<String>(paramsJson),
      'answerJson': serializer.toJson<String>(answerJson),
      'licenseType': serializer.toJson<LicenseType>(licenseType),
      'sourceReference': serializer.toJson<String>(sourceReference),
      'reviewStatus': serializer.toJson<ReviewStatus>(reviewStatus),
    };
  }

  ItemRow copyWith(
          {String? itemId,
          String? conceptId,
          ItemTemplate? template,
          ItemPurpose? itemPurpose,
          String? promptI18nJson,
          String? glossaryIdsJson,
          String? paramsJson,
          String? answerJson,
          LicenseType? licenseType,
          String? sourceReference,
          ReviewStatus? reviewStatus}) =>
      ItemRow(
        itemId: itemId ?? this.itemId,
        conceptId: conceptId ?? this.conceptId,
        template: template ?? this.template,
        itemPurpose: itemPurpose ?? this.itemPurpose,
        promptI18nJson: promptI18nJson ?? this.promptI18nJson,
        glossaryIdsJson: glossaryIdsJson ?? this.glossaryIdsJson,
        paramsJson: paramsJson ?? this.paramsJson,
        answerJson: answerJson ?? this.answerJson,
        licenseType: licenseType ?? this.licenseType,
        sourceReference: sourceReference ?? this.sourceReference,
        reviewStatus: reviewStatus ?? this.reviewStatus,
      );
  ItemRow copyWithCompanion(ItemsCompanion data) {
    return ItemRow(
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      template: data.template.present ? data.template.value : this.template,
      itemPurpose:
          data.itemPurpose.present ? data.itemPurpose.value : this.itemPurpose,
      promptI18nJson: data.promptI18nJson.present
          ? data.promptI18nJson.value
          : this.promptI18nJson,
      glossaryIdsJson: data.glossaryIdsJson.present
          ? data.glossaryIdsJson.value
          : this.glossaryIdsJson,
      paramsJson:
          data.paramsJson.present ? data.paramsJson.value : this.paramsJson,
      answerJson:
          data.answerJson.present ? data.answerJson.value : this.answerJson,
      licenseType:
          data.licenseType.present ? data.licenseType.value : this.licenseType,
      sourceReference: data.sourceReference.present
          ? data.sourceReference.value
          : this.sourceReference,
      reviewStatus: data.reviewStatus.present
          ? data.reviewStatus.value
          : this.reviewStatus,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemRow(')
          ..write('itemId: $itemId, ')
          ..write('conceptId: $conceptId, ')
          ..write('template: $template, ')
          ..write('itemPurpose: $itemPurpose, ')
          ..write('promptI18nJson: $promptI18nJson, ')
          ..write('glossaryIdsJson: $glossaryIdsJson, ')
          ..write('paramsJson: $paramsJson, ')
          ..write('answerJson: $answerJson, ')
          ..write('licenseType: $licenseType, ')
          ..write('sourceReference: $sourceReference, ')
          ..write('reviewStatus: $reviewStatus')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      itemId,
      conceptId,
      template,
      itemPurpose,
      promptI18nJson,
      glossaryIdsJson,
      paramsJson,
      answerJson,
      licenseType,
      sourceReference,
      reviewStatus);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemRow &&
          other.itemId == this.itemId &&
          other.conceptId == this.conceptId &&
          other.template == this.template &&
          other.itemPurpose == this.itemPurpose &&
          other.promptI18nJson == this.promptI18nJson &&
          other.glossaryIdsJson == this.glossaryIdsJson &&
          other.paramsJson == this.paramsJson &&
          other.answerJson == this.answerJson &&
          other.licenseType == this.licenseType &&
          other.sourceReference == this.sourceReference &&
          other.reviewStatus == this.reviewStatus);
}

class ItemsCompanion extends UpdateCompanion<ItemRow> {
  final Value<String> itemId;
  final Value<String> conceptId;
  final Value<ItemTemplate> template;
  final Value<ItemPurpose> itemPurpose;
  final Value<String> promptI18nJson;
  final Value<String> glossaryIdsJson;
  final Value<String> paramsJson;
  final Value<String> answerJson;
  final Value<LicenseType> licenseType;
  final Value<String> sourceReference;
  final Value<ReviewStatus> reviewStatus;
  final Value<int> rowid;
  const ItemsCompanion({
    this.itemId = const Value.absent(),
    this.conceptId = const Value.absent(),
    this.template = const Value.absent(),
    this.itemPurpose = const Value.absent(),
    this.promptI18nJson = const Value.absent(),
    this.glossaryIdsJson = const Value.absent(),
    this.paramsJson = const Value.absent(),
    this.answerJson = const Value.absent(),
    this.licenseType = const Value.absent(),
    this.sourceReference = const Value.absent(),
    this.reviewStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItemsCompanion.insert({
    required String itemId,
    required String conceptId,
    required ItemTemplate template,
    required ItemPurpose itemPurpose,
    required String promptI18nJson,
    this.glossaryIdsJson = const Value.absent(),
    this.paramsJson = const Value.absent(),
    required String answerJson,
    required LicenseType licenseType,
    required String sourceReference,
    this.reviewStatus = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : itemId = Value(itemId),
        conceptId = Value(conceptId),
        template = Value(template),
        itemPurpose = Value(itemPurpose),
        promptI18nJson = Value(promptI18nJson),
        answerJson = Value(answerJson),
        licenseType = Value(licenseType),
        sourceReference = Value(sourceReference);
  static Insertable<ItemRow> custom({
    Expression<String>? itemId,
    Expression<String>? conceptId,
    Expression<String>? template,
    Expression<String>? itemPurpose,
    Expression<String>? promptI18nJson,
    Expression<String>? glossaryIdsJson,
    Expression<String>? paramsJson,
    Expression<String>? answerJson,
    Expression<String>? licenseType,
    Expression<String>? sourceReference,
    Expression<String>? reviewStatus,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (conceptId != null) 'concept_id': conceptId,
      if (template != null) 'template': template,
      if (itemPurpose != null) 'item_purpose': itemPurpose,
      if (promptI18nJson != null) 'prompt_i18n_json': promptI18nJson,
      if (glossaryIdsJson != null) 'glossary_ids_json': glossaryIdsJson,
      if (paramsJson != null) 'params_json': paramsJson,
      if (answerJson != null) 'answer_json': answerJson,
      if (licenseType != null) 'license_type': licenseType,
      if (sourceReference != null) 'source_reference': sourceReference,
      if (reviewStatus != null) 'review_status': reviewStatus,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItemsCompanion copyWith(
      {Value<String>? itemId,
      Value<String>? conceptId,
      Value<ItemTemplate>? template,
      Value<ItemPurpose>? itemPurpose,
      Value<String>? promptI18nJson,
      Value<String>? glossaryIdsJson,
      Value<String>? paramsJson,
      Value<String>? answerJson,
      Value<LicenseType>? licenseType,
      Value<String>? sourceReference,
      Value<ReviewStatus>? reviewStatus,
      Value<int>? rowid}) {
    return ItemsCompanion(
      itemId: itemId ?? this.itemId,
      conceptId: conceptId ?? this.conceptId,
      template: template ?? this.template,
      itemPurpose: itemPurpose ?? this.itemPurpose,
      promptI18nJson: promptI18nJson ?? this.promptI18nJson,
      glossaryIdsJson: glossaryIdsJson ?? this.glossaryIdsJson,
      paramsJson: paramsJson ?? this.paramsJson,
      answerJson: answerJson ?? this.answerJson,
      licenseType: licenseType ?? this.licenseType,
      sourceReference: sourceReference ?? this.sourceReference,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (template.present) {
      map['template'] = Variable<String>(
          $ItemsTable.$convertertemplate.toSql(template.value));
    }
    if (itemPurpose.present) {
      map['item_purpose'] = Variable<String>(
          $ItemsTable.$converteritemPurpose.toSql(itemPurpose.value));
    }
    if (promptI18nJson.present) {
      map['prompt_i18n_json'] = Variable<String>(promptI18nJson.value);
    }
    if (glossaryIdsJson.present) {
      map['glossary_ids_json'] = Variable<String>(glossaryIdsJson.value);
    }
    if (paramsJson.present) {
      map['params_json'] = Variable<String>(paramsJson.value);
    }
    if (answerJson.present) {
      map['answer_json'] = Variable<String>(answerJson.value);
    }
    if (licenseType.present) {
      map['license_type'] = Variable<String>(
          $ItemsTable.$converterlicenseType.toSql(licenseType.value));
    }
    if (sourceReference.present) {
      map['source_reference'] = Variable<String>(sourceReference.value);
    }
    if (reviewStatus.present) {
      map['review_status'] = Variable<String>(
          $ItemsTable.$converterreviewStatus.toSql(reviewStatus.value));
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemsCompanion(')
          ..write('itemId: $itemId, ')
          ..write('conceptId: $conceptId, ')
          ..write('template: $template, ')
          ..write('itemPurpose: $itemPurpose, ')
          ..write('promptI18nJson: $promptI18nJson, ')
          ..write('glossaryIdsJson: $glossaryIdsJson, ')
          ..write('paramsJson: $paramsJson, ')
          ..write('answerJson: $answerJson, ')
          ..write('licenseType: $licenseType, ')
          ..write('sourceReference: $sourceReference, ')
          ..write('reviewStatus: $reviewStatus, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ItemStepsTable extends ItemSteps
    with TableInfo<$ItemStepsTable, ItemStepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemStepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
      'item_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES items (item_id) ON DELETE CASCADE'));
  static const VerificationMeta _stepIndexMeta =
      const VerificationMeta('stepIndex');
  @override
  late final GeneratedColumn<int> stepIndex = GeneratedColumn<int>(
      'step_index', aliasedName, false,
      check: () => ComparableExpr(stepIndex).isBiggerOrEqualValue(0),
      type: DriftSqlType.int,
      requiredDuringInsert: true);
  static const VerificationMeta _stepIdMeta = const VerificationMeta('stepId');
  @override
  late final GeneratedColumn<String> stepId = GeneratedColumn<String>(
      'step_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _expectedBlocksJsonMeta =
      const VerificationMeta('expectedBlocksJson');
  @override
  late final GeneratedColumn<String> expectedBlocksJson =
      GeneratedColumn<String>('expected_blocks_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _hintsI18nJsonMeta =
      const VerificationMeta('hintsI18nJson');
  @override
  late final GeneratedColumn<String> hintsI18nJson = GeneratedColumn<String>(
      'hints_i18n_json', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultValue: const Constant('[]'));
  static const VerificationMeta _misconceptionIdsJsonMeta =
      const VerificationMeta('misconceptionIdsJson');
  @override
  late final GeneratedColumn<String> misconceptionIdsJson =
      GeneratedColumn<String>('misconception_ids_json', aliasedName, false,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultValue: const Constant('[]'));
  @override
  List<GeneratedColumn> get $columns => [
        itemId,
        stepIndex,
        stepId,
        expectedBlocksJson,
        hintsI18nJson,
        misconceptionIdsJson
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'item_steps';
  @override
  VerificationContext validateIntegrity(Insertable<ItemStepRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('step_index')) {
      context.handle(_stepIndexMeta,
          stepIndex.isAcceptableOrUnknown(data['step_index']!, _stepIndexMeta));
    } else if (isInserting) {
      context.missing(_stepIndexMeta);
    }
    if (data.containsKey('step_id')) {
      context.handle(_stepIdMeta,
          stepId.isAcceptableOrUnknown(data['step_id']!, _stepIdMeta));
    } else if (isInserting) {
      context.missing(_stepIdMeta);
    }
    if (data.containsKey('expected_blocks_json')) {
      context.handle(
          _expectedBlocksJsonMeta,
          expectedBlocksJson.isAcceptableOrUnknown(
              data['expected_blocks_json']!, _expectedBlocksJsonMeta));
    } else if (isInserting) {
      context.missing(_expectedBlocksJsonMeta);
    }
    if (data.containsKey('hints_i18n_json')) {
      context.handle(
          _hintsI18nJsonMeta,
          hintsI18nJson.isAcceptableOrUnknown(
              data['hints_i18n_json']!, _hintsI18nJsonMeta));
    }
    if (data.containsKey('misconception_ids_json')) {
      context.handle(
          _misconceptionIdsJsonMeta,
          misconceptionIdsJson.isAcceptableOrUnknown(
              data['misconception_ids_json']!, _misconceptionIdsJsonMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {itemId, stepIndex};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {itemId, stepId},
      ];
  @override
  ItemStepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ItemStepRow(
      itemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_id'])!,
      stepIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}step_index'])!,
      stepId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}step_id'])!,
      expectedBlocksJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}expected_blocks_json'])!,
      hintsI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}hints_i18n_json'])!,
      misconceptionIdsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}misconception_ids_json'])!,
    );
  }

  @override
  $ItemStepsTable createAlias(String alias) {
    return $ItemStepsTable(attachedDatabase, alias);
  }
}

class ItemStepRow extends DataClass implements Insertable<ItemStepRow> {
  final String itemId;
  final int stepIndex;
  final String stepId;
  final String expectedBlocksJson;
  final String hintsI18nJson;
  final String misconceptionIdsJson;
  const ItemStepRow(
      {required this.itemId,
      required this.stepIndex,
      required this.stepId,
      required this.expectedBlocksJson,
      required this.hintsI18nJson,
      required this.misconceptionIdsJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['item_id'] = Variable<String>(itemId);
    map['step_index'] = Variable<int>(stepIndex);
    map['step_id'] = Variable<String>(stepId);
    map['expected_blocks_json'] = Variable<String>(expectedBlocksJson);
    map['hints_i18n_json'] = Variable<String>(hintsI18nJson);
    map['misconception_ids_json'] = Variable<String>(misconceptionIdsJson);
    return map;
  }

  ItemStepsCompanion toCompanion(bool nullToAbsent) {
    return ItemStepsCompanion(
      itemId: Value(itemId),
      stepIndex: Value(stepIndex),
      stepId: Value(stepId),
      expectedBlocksJson: Value(expectedBlocksJson),
      hintsI18nJson: Value(hintsI18nJson),
      misconceptionIdsJson: Value(misconceptionIdsJson),
    );
  }

  factory ItemStepRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ItemStepRow(
      itemId: serializer.fromJson<String>(json['itemId']),
      stepIndex: serializer.fromJson<int>(json['stepIndex']),
      stepId: serializer.fromJson<String>(json['stepId']),
      expectedBlocksJson:
          serializer.fromJson<String>(json['expectedBlocksJson']),
      hintsI18nJson: serializer.fromJson<String>(json['hintsI18nJson']),
      misconceptionIdsJson:
          serializer.fromJson<String>(json['misconceptionIdsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'itemId': serializer.toJson<String>(itemId),
      'stepIndex': serializer.toJson<int>(stepIndex),
      'stepId': serializer.toJson<String>(stepId),
      'expectedBlocksJson': serializer.toJson<String>(expectedBlocksJson),
      'hintsI18nJson': serializer.toJson<String>(hintsI18nJson),
      'misconceptionIdsJson': serializer.toJson<String>(misconceptionIdsJson),
    };
  }

  ItemStepRow copyWith(
          {String? itemId,
          int? stepIndex,
          String? stepId,
          String? expectedBlocksJson,
          String? hintsI18nJson,
          String? misconceptionIdsJson}) =>
      ItemStepRow(
        itemId: itemId ?? this.itemId,
        stepIndex: stepIndex ?? this.stepIndex,
        stepId: stepId ?? this.stepId,
        expectedBlocksJson: expectedBlocksJson ?? this.expectedBlocksJson,
        hintsI18nJson: hintsI18nJson ?? this.hintsI18nJson,
        misconceptionIdsJson: misconceptionIdsJson ?? this.misconceptionIdsJson,
      );
  ItemStepRow copyWithCompanion(ItemStepsCompanion data) {
    return ItemStepRow(
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      stepIndex: data.stepIndex.present ? data.stepIndex.value : this.stepIndex,
      stepId: data.stepId.present ? data.stepId.value : this.stepId,
      expectedBlocksJson: data.expectedBlocksJson.present
          ? data.expectedBlocksJson.value
          : this.expectedBlocksJson,
      hintsI18nJson: data.hintsI18nJson.present
          ? data.hintsI18nJson.value
          : this.hintsI18nJson,
      misconceptionIdsJson: data.misconceptionIdsJson.present
          ? data.misconceptionIdsJson.value
          : this.misconceptionIdsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ItemStepRow(')
          ..write('itemId: $itemId, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('stepId: $stepId, ')
          ..write('expectedBlocksJson: $expectedBlocksJson, ')
          ..write('hintsI18nJson: $hintsI18nJson, ')
          ..write('misconceptionIdsJson: $misconceptionIdsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(itemId, stepIndex, stepId, expectedBlocksJson,
      hintsI18nJson, misconceptionIdsJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ItemStepRow &&
          other.itemId == this.itemId &&
          other.stepIndex == this.stepIndex &&
          other.stepId == this.stepId &&
          other.expectedBlocksJson == this.expectedBlocksJson &&
          other.hintsI18nJson == this.hintsI18nJson &&
          other.misconceptionIdsJson == this.misconceptionIdsJson);
}

class ItemStepsCompanion extends UpdateCompanion<ItemStepRow> {
  final Value<String> itemId;
  final Value<int> stepIndex;
  final Value<String> stepId;
  final Value<String> expectedBlocksJson;
  final Value<String> hintsI18nJson;
  final Value<String> misconceptionIdsJson;
  final Value<int> rowid;
  const ItemStepsCompanion({
    this.itemId = const Value.absent(),
    this.stepIndex = const Value.absent(),
    this.stepId = const Value.absent(),
    this.expectedBlocksJson = const Value.absent(),
    this.hintsI18nJson = const Value.absent(),
    this.misconceptionIdsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ItemStepsCompanion.insert({
    required String itemId,
    required int stepIndex,
    required String stepId,
    required String expectedBlocksJson,
    this.hintsI18nJson = const Value.absent(),
    this.misconceptionIdsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : itemId = Value(itemId),
        stepIndex = Value(stepIndex),
        stepId = Value(stepId),
        expectedBlocksJson = Value(expectedBlocksJson);
  static Insertable<ItemStepRow> custom({
    Expression<String>? itemId,
    Expression<int>? stepIndex,
    Expression<String>? stepId,
    Expression<String>? expectedBlocksJson,
    Expression<String>? hintsI18nJson,
    Expression<String>? misconceptionIdsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (itemId != null) 'item_id': itemId,
      if (stepIndex != null) 'step_index': stepIndex,
      if (stepId != null) 'step_id': stepId,
      if (expectedBlocksJson != null)
        'expected_blocks_json': expectedBlocksJson,
      if (hintsI18nJson != null) 'hints_i18n_json': hintsI18nJson,
      if (misconceptionIdsJson != null)
        'misconception_ids_json': misconceptionIdsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ItemStepsCompanion copyWith(
      {Value<String>? itemId,
      Value<int>? stepIndex,
      Value<String>? stepId,
      Value<String>? expectedBlocksJson,
      Value<String>? hintsI18nJson,
      Value<String>? misconceptionIdsJson,
      Value<int>? rowid}) {
    return ItemStepsCompanion(
      itemId: itemId ?? this.itemId,
      stepIndex: stepIndex ?? this.stepIndex,
      stepId: stepId ?? this.stepId,
      expectedBlocksJson: expectedBlocksJson ?? this.expectedBlocksJson,
      hintsI18nJson: hintsI18nJson ?? this.hintsI18nJson,
      misconceptionIdsJson: misconceptionIdsJson ?? this.misconceptionIdsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (stepIndex.present) {
      map['step_index'] = Variable<int>(stepIndex.value);
    }
    if (stepId.present) {
      map['step_id'] = Variable<String>(stepId.value);
    }
    if (expectedBlocksJson.present) {
      map['expected_blocks_json'] = Variable<String>(expectedBlocksJson.value);
    }
    if (hintsI18nJson.present) {
      map['hints_i18n_json'] = Variable<String>(hintsI18nJson.value);
    }
    if (misconceptionIdsJson.present) {
      map['misconception_ids_json'] =
          Variable<String>(misconceptionIdsJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemStepsCompanion(')
          ..write('itemId: $itemId, ')
          ..write('stepIndex: $stepIndex, ')
          ..write('stepId: $stepId, ')
          ..write('expectedBlocksJson: $expectedBlocksJson, ')
          ..write('hintsI18nJson: $hintsI18nJson, ')
          ..write('misconceptionIdsJson: $misconceptionIdsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MisconceptionsTable extends Misconceptions
    with TableInfo<$MisconceptionsTable, MisconceptionRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MisconceptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _misconceptionIdMeta =
      const VerificationMeta('misconceptionId');
  @override
  late final GeneratedColumn<String> misconceptionId = GeneratedColumn<String>(
      'misconception_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionI18nJsonMeta =
      const VerificationMeta('descriptionI18nJson');
  @override
  late final GeneratedColumn<String> descriptionI18nJson =
      GeneratedColumn<String>('description_i18n_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _learnerHintI18nJsonMeta =
      const VerificationMeta('learnerHintI18nJson');
  @override
  late final GeneratedColumn<String> learnerHintI18nJson =
      GeneratedColumn<String>('learner_hint_i18n_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tutorQuestionI18nJsonMeta =
      const VerificationMeta('tutorQuestionI18nJson');
  @override
  late final GeneratedColumn<String> tutorQuestionI18nJson =
      GeneratedColumn<String>('tutor_question_i18n_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _remediationConceptIdMeta =
      const VerificationMeta('remediationConceptId');
  @override
  late final GeneratedColumn<String> remediationConceptId =
      GeneratedColumn<String>(
          'remediation_concept_id', aliasedName, true,
          type: DriftSqlType.string,
          requiredDuringInsert: false,
          defaultConstraints: GeneratedColumn.constraintIsAlways(
              'REFERENCES concepts (concept_id) ON DELETE SET NULL'));
  @override
  List<GeneratedColumn> get $columns => [
        misconceptionId,
        descriptionI18nJson,
        learnerHintI18nJson,
        tutorQuestionI18nJson,
        remediationConceptId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'misconceptions';
  @override
  VerificationContext validateIntegrity(Insertable<MisconceptionRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('misconception_id')) {
      context.handle(
          _misconceptionIdMeta,
          misconceptionId.isAcceptableOrUnknown(
              data['misconception_id']!, _misconceptionIdMeta));
    } else if (isInserting) {
      context.missing(_misconceptionIdMeta);
    }
    if (data.containsKey('description_i18n_json')) {
      context.handle(
          _descriptionI18nJsonMeta,
          descriptionI18nJson.isAcceptableOrUnknown(
              data['description_i18n_json']!, _descriptionI18nJsonMeta));
    } else if (isInserting) {
      context.missing(_descriptionI18nJsonMeta);
    }
    if (data.containsKey('learner_hint_i18n_json')) {
      context.handle(
          _learnerHintI18nJsonMeta,
          learnerHintI18nJson.isAcceptableOrUnknown(
              data['learner_hint_i18n_json']!, _learnerHintI18nJsonMeta));
    } else if (isInserting) {
      context.missing(_learnerHintI18nJsonMeta);
    }
    if (data.containsKey('tutor_question_i18n_json')) {
      context.handle(
          _tutorQuestionI18nJsonMeta,
          tutorQuestionI18nJson.isAcceptableOrUnknown(
              data['tutor_question_i18n_json']!, _tutorQuestionI18nJsonMeta));
    } else if (isInserting) {
      context.missing(_tutorQuestionI18nJsonMeta);
    }
    if (data.containsKey('remediation_concept_id')) {
      context.handle(
          _remediationConceptIdMeta,
          remediationConceptId.isAcceptableOrUnknown(
              data['remediation_concept_id']!, _remediationConceptIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {misconceptionId};
  @override
  MisconceptionRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MisconceptionRow(
      misconceptionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}misconception_id'])!,
      descriptionI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}description_i18n_json'])!,
      learnerHintI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}learner_hint_i18n_json'])!,
      tutorQuestionI18nJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tutor_question_i18n_json'])!,
      remediationConceptId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}remediation_concept_id']),
    );
  }

  @override
  $MisconceptionsTable createAlias(String alias) {
    return $MisconceptionsTable(attachedDatabase, alias);
  }
}

class MisconceptionRow extends DataClass
    implements Insertable<MisconceptionRow> {
  final String misconceptionId;
  final String descriptionI18nJson;

  /// 3 niveaux d'indices gradués par langue.
  final String learnerHintI18nJson;
  final String tutorQuestionI18nJson;
  final String? remediationConceptId;
  const MisconceptionRow(
      {required this.misconceptionId,
      required this.descriptionI18nJson,
      required this.learnerHintI18nJson,
      required this.tutorQuestionI18nJson,
      this.remediationConceptId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['misconception_id'] = Variable<String>(misconceptionId);
    map['description_i18n_json'] = Variable<String>(descriptionI18nJson);
    map['learner_hint_i18n_json'] = Variable<String>(learnerHintI18nJson);
    map['tutor_question_i18n_json'] = Variable<String>(tutorQuestionI18nJson);
    if (!nullToAbsent || remediationConceptId != null) {
      map['remediation_concept_id'] = Variable<String>(remediationConceptId);
    }
    return map;
  }

  MisconceptionsCompanion toCompanion(bool nullToAbsent) {
    return MisconceptionsCompanion(
      misconceptionId: Value(misconceptionId),
      descriptionI18nJson: Value(descriptionI18nJson),
      learnerHintI18nJson: Value(learnerHintI18nJson),
      tutorQuestionI18nJson: Value(tutorQuestionI18nJson),
      remediationConceptId: remediationConceptId == null && nullToAbsent
          ? const Value.absent()
          : Value(remediationConceptId),
    );
  }

  factory MisconceptionRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MisconceptionRow(
      misconceptionId: serializer.fromJson<String>(json['misconceptionId']),
      descriptionI18nJson:
          serializer.fromJson<String>(json['descriptionI18nJson']),
      learnerHintI18nJson:
          serializer.fromJson<String>(json['learnerHintI18nJson']),
      tutorQuestionI18nJson:
          serializer.fromJson<String>(json['tutorQuestionI18nJson']),
      remediationConceptId:
          serializer.fromJson<String?>(json['remediationConceptId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'misconceptionId': serializer.toJson<String>(misconceptionId),
      'descriptionI18nJson': serializer.toJson<String>(descriptionI18nJson),
      'learnerHintI18nJson': serializer.toJson<String>(learnerHintI18nJson),
      'tutorQuestionI18nJson': serializer.toJson<String>(tutorQuestionI18nJson),
      'remediationConceptId': serializer.toJson<String?>(remediationConceptId),
    };
  }

  MisconceptionRow copyWith(
          {String? misconceptionId,
          String? descriptionI18nJson,
          String? learnerHintI18nJson,
          String? tutorQuestionI18nJson,
          Value<String?> remediationConceptId = const Value.absent()}) =>
      MisconceptionRow(
        misconceptionId: misconceptionId ?? this.misconceptionId,
        descriptionI18nJson: descriptionI18nJson ?? this.descriptionI18nJson,
        learnerHintI18nJson: learnerHintI18nJson ?? this.learnerHintI18nJson,
        tutorQuestionI18nJson:
            tutorQuestionI18nJson ?? this.tutorQuestionI18nJson,
        remediationConceptId: remediationConceptId.present
            ? remediationConceptId.value
            : this.remediationConceptId,
      );
  MisconceptionRow copyWithCompanion(MisconceptionsCompanion data) {
    return MisconceptionRow(
      misconceptionId: data.misconceptionId.present
          ? data.misconceptionId.value
          : this.misconceptionId,
      descriptionI18nJson: data.descriptionI18nJson.present
          ? data.descriptionI18nJson.value
          : this.descriptionI18nJson,
      learnerHintI18nJson: data.learnerHintI18nJson.present
          ? data.learnerHintI18nJson.value
          : this.learnerHintI18nJson,
      tutorQuestionI18nJson: data.tutorQuestionI18nJson.present
          ? data.tutorQuestionI18nJson.value
          : this.tutorQuestionI18nJson,
      remediationConceptId: data.remediationConceptId.present
          ? data.remediationConceptId.value
          : this.remediationConceptId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MisconceptionRow(')
          ..write('misconceptionId: $misconceptionId, ')
          ..write('descriptionI18nJson: $descriptionI18nJson, ')
          ..write('learnerHintI18nJson: $learnerHintI18nJson, ')
          ..write('tutorQuestionI18nJson: $tutorQuestionI18nJson, ')
          ..write('remediationConceptId: $remediationConceptId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(misconceptionId, descriptionI18nJson,
      learnerHintI18nJson, tutorQuestionI18nJson, remediationConceptId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MisconceptionRow &&
          other.misconceptionId == this.misconceptionId &&
          other.descriptionI18nJson == this.descriptionI18nJson &&
          other.learnerHintI18nJson == this.learnerHintI18nJson &&
          other.tutorQuestionI18nJson == this.tutorQuestionI18nJson &&
          other.remediationConceptId == this.remediationConceptId);
}

class MisconceptionsCompanion extends UpdateCompanion<MisconceptionRow> {
  final Value<String> misconceptionId;
  final Value<String> descriptionI18nJson;
  final Value<String> learnerHintI18nJson;
  final Value<String> tutorQuestionI18nJson;
  final Value<String?> remediationConceptId;
  final Value<int> rowid;
  const MisconceptionsCompanion({
    this.misconceptionId = const Value.absent(),
    this.descriptionI18nJson = const Value.absent(),
    this.learnerHintI18nJson = const Value.absent(),
    this.tutorQuestionI18nJson = const Value.absent(),
    this.remediationConceptId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MisconceptionsCompanion.insert({
    required String misconceptionId,
    required String descriptionI18nJson,
    required String learnerHintI18nJson,
    required String tutorQuestionI18nJson,
    this.remediationConceptId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : misconceptionId = Value(misconceptionId),
        descriptionI18nJson = Value(descriptionI18nJson),
        learnerHintI18nJson = Value(learnerHintI18nJson),
        tutorQuestionI18nJson = Value(tutorQuestionI18nJson);
  static Insertable<MisconceptionRow> custom({
    Expression<String>? misconceptionId,
    Expression<String>? descriptionI18nJson,
    Expression<String>? learnerHintI18nJson,
    Expression<String>? tutorQuestionI18nJson,
    Expression<String>? remediationConceptId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (misconceptionId != null) 'misconception_id': misconceptionId,
      if (descriptionI18nJson != null)
        'description_i18n_json': descriptionI18nJson,
      if (learnerHintI18nJson != null)
        'learner_hint_i18n_json': learnerHintI18nJson,
      if (tutorQuestionI18nJson != null)
        'tutor_question_i18n_json': tutorQuestionI18nJson,
      if (remediationConceptId != null)
        'remediation_concept_id': remediationConceptId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MisconceptionsCompanion copyWith(
      {Value<String>? misconceptionId,
      Value<String>? descriptionI18nJson,
      Value<String>? learnerHintI18nJson,
      Value<String>? tutorQuestionI18nJson,
      Value<String?>? remediationConceptId,
      Value<int>? rowid}) {
    return MisconceptionsCompanion(
      misconceptionId: misconceptionId ?? this.misconceptionId,
      descriptionI18nJson: descriptionI18nJson ?? this.descriptionI18nJson,
      learnerHintI18nJson: learnerHintI18nJson ?? this.learnerHintI18nJson,
      tutorQuestionI18nJson:
          tutorQuestionI18nJson ?? this.tutorQuestionI18nJson,
      remediationConceptId: remediationConceptId ?? this.remediationConceptId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (misconceptionId.present) {
      map['misconception_id'] = Variable<String>(misconceptionId.value);
    }
    if (descriptionI18nJson.present) {
      map['description_i18n_json'] =
          Variable<String>(descriptionI18nJson.value);
    }
    if (learnerHintI18nJson.present) {
      map['learner_hint_i18n_json'] =
          Variable<String>(learnerHintI18nJson.value);
    }
    if (tutorQuestionI18nJson.present) {
      map['tutor_question_i18n_json'] =
          Variable<String>(tutorQuestionI18nJson.value);
    }
    if (remediationConceptId.present) {
      map['remediation_concept_id'] =
          Variable<String>(remediationConceptId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MisconceptionsCompanion(')
          ..write('misconceptionId: $misconceptionId, ')
          ..write('descriptionI18nJson: $descriptionI18nJson, ')
          ..write('learnerHintI18nJson: $learnerHintI18nJson, ')
          ..write('tutorQuestionI18nJson: $tutorQuestionI18nJson, ')
          ..write('remediationConceptId: $remediationConceptId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $GlossaryTermsTable extends GlossaryTerms
    with TableInfo<$GlossaryTermsTable, GlossaryTermRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GlossaryTermsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _termIdMeta = const VerificationMeta('termId');
  @override
  late final GeneratedColumn<String> termId = GeneratedColumn<String>(
      'term_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _categoryMeta =
      const VerificationMeta('category');
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
      'category', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _translationsJsonMeta =
      const VerificationMeta('translationsJson');
  @override
  late final GeneratedColumn<String> translationsJson = GeneratedColumn<String>(
      'translations_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [termId, category, translationsJson];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'glossary_terms';
  @override
  VerificationContext validateIntegrity(Insertable<GlossaryTermRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('term_id')) {
      context.handle(_termIdMeta,
          termId.isAcceptableOrUnknown(data['term_id']!, _termIdMeta));
    } else if (isInserting) {
      context.missing(_termIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(_categoryMeta,
          category.isAcceptableOrUnknown(data['category']!, _categoryMeta));
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('translations_json')) {
      context.handle(
          _translationsJsonMeta,
          translationsJson.isAcceptableOrUnknown(
              data['translations_json']!, _translationsJsonMeta));
    } else if (isInserting) {
      context.missing(_translationsJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {termId};
  @override
  GlossaryTermRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GlossaryTermRow(
      termId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}term_id'])!,
      category: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      translationsJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}translations_json'])!,
    );
  }

  @override
  $GlossaryTermsTable createAlias(String alias) {
    return $GlossaryTermsTable(attachedDatabase, alias);
  }
}

class GlossaryTermRow extends DataClass implements Insertable<GlossaryTermRow> {
  final String termId;
  final String category;

  /// `{"en": {"title", "def", "reviewer"}, "fr": {...}, "es": {...}}`.
  final String translationsJson;
  const GlossaryTermRow(
      {required this.termId,
      required this.category,
      required this.translationsJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['term_id'] = Variable<String>(termId);
    map['category'] = Variable<String>(category);
    map['translations_json'] = Variable<String>(translationsJson);
    return map;
  }

  GlossaryTermsCompanion toCompanion(bool nullToAbsent) {
    return GlossaryTermsCompanion(
      termId: Value(termId),
      category: Value(category),
      translationsJson: Value(translationsJson),
    );
  }

  factory GlossaryTermRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GlossaryTermRow(
      termId: serializer.fromJson<String>(json['termId']),
      category: serializer.fromJson<String>(json['category']),
      translationsJson: serializer.fromJson<String>(json['translationsJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'termId': serializer.toJson<String>(termId),
      'category': serializer.toJson<String>(category),
      'translationsJson': serializer.toJson<String>(translationsJson),
    };
  }

  GlossaryTermRow copyWith(
          {String? termId, String? category, String? translationsJson}) =>
      GlossaryTermRow(
        termId: termId ?? this.termId,
        category: category ?? this.category,
        translationsJson: translationsJson ?? this.translationsJson,
      );
  GlossaryTermRow copyWithCompanion(GlossaryTermsCompanion data) {
    return GlossaryTermRow(
      termId: data.termId.present ? data.termId.value : this.termId,
      category: data.category.present ? data.category.value : this.category,
      translationsJson: data.translationsJson.present
          ? data.translationsJson.value
          : this.translationsJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryTermRow(')
          ..write('termId: $termId, ')
          ..write('category: $category, ')
          ..write('translationsJson: $translationsJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(termId, category, translationsJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GlossaryTermRow &&
          other.termId == this.termId &&
          other.category == this.category &&
          other.translationsJson == this.translationsJson);
}

class GlossaryTermsCompanion extends UpdateCompanion<GlossaryTermRow> {
  final Value<String> termId;
  final Value<String> category;
  final Value<String> translationsJson;
  final Value<int> rowid;
  const GlossaryTermsCompanion({
    this.termId = const Value.absent(),
    this.category = const Value.absent(),
    this.translationsJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GlossaryTermsCompanion.insert({
    required String termId,
    required String category,
    required String translationsJson,
    this.rowid = const Value.absent(),
  })  : termId = Value(termId),
        category = Value(category),
        translationsJson = Value(translationsJson);
  static Insertable<GlossaryTermRow> custom({
    Expression<String>? termId,
    Expression<String>? category,
    Expression<String>? translationsJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (termId != null) 'term_id': termId,
      if (category != null) 'category': category,
      if (translationsJson != null) 'translations_json': translationsJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GlossaryTermsCompanion copyWith(
      {Value<String>? termId,
      Value<String>? category,
      Value<String>? translationsJson,
      Value<int>? rowid}) {
    return GlossaryTermsCompanion(
      termId: termId ?? this.termId,
      category: category ?? this.category,
      translationsJson: translationsJson ?? this.translationsJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (termId.present) {
      map['term_id'] = Variable<String>(termId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (translationsJson.present) {
      map['translations_json'] = Variable<String>(translationsJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GlossaryTermsCompanion(')
          ..write('termId: $termId, ')
          ..write('category: $category, ')
          ..write('translationsJson: $translationsJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReviewStatesTable extends ReviewStates
    with TableInfo<$ReviewStatesTable, ReviewStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReviewStatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  static const VerificationMeta _conceptIdMeta =
      const VerificationMeta('conceptId');
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
      'concept_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES concepts (concept_id) ON DELETE CASCADE'));
  static const VerificationMeta _proceduralMasteryPctMeta =
      const VerificationMeta('proceduralMasteryPct');
  @override
  late final GeneratedColumn<double> proceduralMasteryPct =
      GeneratedColumn<double>(
          'procedural_mastery_pct', aliasedName, false,
          check: () =>
              ComparableExpr(proceduralMasteryPct).isBetweenValues(0, 100),
          type: DriftSqlType.double,
          requiredDuringInsert: false,
          defaultValue: const Constant(0.0));
  static const VerificationMeta _conceptualMasteryPctMeta =
      const VerificationMeta('conceptualMasteryPct');
  @override
  late final GeneratedColumn<double> conceptualMasteryPct =
      GeneratedColumn<double>(
          'conceptual_mastery_pct', aliasedName, false,
          check: () =>
              ComparableExpr(conceptualMasteryPct).isBetweenValues(0, 100),
          type: DriftSqlType.double,
          requiredDuringInsert: false,
          defaultValue: const Constant(0.0));
  static const VerificationMeta _fsrsStabilityMeta =
      const VerificationMeta('fsrsStability');
  @override
  late final GeneratedColumn<double> fsrsStability = GeneratedColumn<double>(
      'fsrs_stability', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _fsrsDifficultyMeta =
      const VerificationMeta('fsrsDifficulty');
  @override
  late final GeneratedColumn<double> fsrsDifficulty = GeneratedColumn<double>(
      'fsrs_difficulty', aliasedName, false,
      type: DriftSqlType.double,
      requiredDuringInsert: false,
      defaultValue: const Constant(0.0));
  static const VerificationMeta _fsrsRepsMeta =
      const VerificationMeta('fsrsReps');
  @override
  late final GeneratedColumn<int> fsrsReps = GeneratedColumn<int>(
      'fsrs_reps', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _fsrsLapsesMeta =
      const VerificationMeta('fsrsLapses');
  @override
  late final GeneratedColumn<int> fsrsLapses = GeneratedColumn<int>(
      'fsrs_lapses', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _nextReviewAtMeta =
      const VerificationMeta('nextReviewAt');
  @override
  late final GeneratedColumn<int> nextReviewAt = GeneratedColumn<int>(
      'next_review_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastReviewedAtMeta =
      const VerificationMeta('lastReviewedAt');
  @override
  late final GeneratedColumn<int> lastReviewedAt = GeneratedColumn<int>(
      'last_reviewed_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        profileId,
        conceptId,
        proceduralMasteryPct,
        conceptualMasteryPct,
        fsrsStability,
        fsrsDifficulty,
        fsrsReps,
        fsrsLapses,
        nextReviewAt,
        lastReviewedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_states';
  @override
  VerificationContext validateIntegrity(Insertable<ReviewStateRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('concept_id')) {
      context.handle(_conceptIdMeta,
          conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta));
    } else if (isInserting) {
      context.missing(_conceptIdMeta);
    }
    if (data.containsKey('procedural_mastery_pct')) {
      context.handle(
          _proceduralMasteryPctMeta,
          proceduralMasteryPct.isAcceptableOrUnknown(
              data['procedural_mastery_pct']!, _proceduralMasteryPctMeta));
    }
    if (data.containsKey('conceptual_mastery_pct')) {
      context.handle(
          _conceptualMasteryPctMeta,
          conceptualMasteryPct.isAcceptableOrUnknown(
              data['conceptual_mastery_pct']!, _conceptualMasteryPctMeta));
    }
    if (data.containsKey('fsrs_stability')) {
      context.handle(
          _fsrsStabilityMeta,
          fsrsStability.isAcceptableOrUnknown(
              data['fsrs_stability']!, _fsrsStabilityMeta));
    }
    if (data.containsKey('fsrs_difficulty')) {
      context.handle(
          _fsrsDifficultyMeta,
          fsrsDifficulty.isAcceptableOrUnknown(
              data['fsrs_difficulty']!, _fsrsDifficultyMeta));
    }
    if (data.containsKey('fsrs_reps')) {
      context.handle(_fsrsRepsMeta,
          fsrsReps.isAcceptableOrUnknown(data['fsrs_reps']!, _fsrsRepsMeta));
    }
    if (data.containsKey('fsrs_lapses')) {
      context.handle(
          _fsrsLapsesMeta,
          fsrsLapses.isAcceptableOrUnknown(
              data['fsrs_lapses']!, _fsrsLapsesMeta));
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
          _nextReviewAtMeta,
          nextReviewAt.isAcceptableOrUnknown(
              data['next_review_at']!, _nextReviewAtMeta));
    }
    if (data.containsKey('last_reviewed_at')) {
      context.handle(
          _lastReviewedAtMeta,
          lastReviewedAt.isAcceptableOrUnknown(
              data['last_reviewed_at']!, _lastReviewedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId, conceptId};
  @override
  ReviewStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewStateRow(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      conceptId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_id'])!,
      proceduralMasteryPct: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}procedural_mastery_pct'])!,
      conceptualMasteryPct: attachedDatabase.typeMapping.read(
          DriftSqlType.double,
          data['${effectivePrefix}conceptual_mastery_pct'])!,
      fsrsStability: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}fsrs_stability'])!,
      fsrsDifficulty: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}fsrs_difficulty'])!,
      fsrsReps: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fsrs_reps'])!,
      fsrsLapses: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}fsrs_lapses'])!,
      nextReviewAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}next_review_at']),
      lastReviewedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}last_reviewed_at']),
    );
  }

  @override
  $ReviewStatesTable createAlias(String alias) {
    return $ReviewStatesTable(attachedDatabase, alias);
  }
}

class ReviewStateRow extends DataClass implements Insertable<ReviewStateRow> {
  final String profileId;
  final String conceptId;
  final double proceduralMasteryPct;
  final double conceptualMasteryPct;
  final double fsrsStability;
  final double fsrsDifficulty;
  final int fsrsReps;
  final int fsrsLapses;
  final int? nextReviewAt;
  final int? lastReviewedAt;
  const ReviewStateRow(
      {required this.profileId,
      required this.conceptId,
      required this.proceduralMasteryPct,
      required this.conceptualMasteryPct,
      required this.fsrsStability,
      required this.fsrsDifficulty,
      required this.fsrsReps,
      required this.fsrsLapses,
      this.nextReviewAt,
      this.lastReviewedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['concept_id'] = Variable<String>(conceptId);
    map['procedural_mastery_pct'] = Variable<double>(proceduralMasteryPct);
    map['conceptual_mastery_pct'] = Variable<double>(conceptualMasteryPct);
    map['fsrs_stability'] = Variable<double>(fsrsStability);
    map['fsrs_difficulty'] = Variable<double>(fsrsDifficulty);
    map['fsrs_reps'] = Variable<int>(fsrsReps);
    map['fsrs_lapses'] = Variable<int>(fsrsLapses);
    if (!nullToAbsent || nextReviewAt != null) {
      map['next_review_at'] = Variable<int>(nextReviewAt);
    }
    if (!nullToAbsent || lastReviewedAt != null) {
      map['last_reviewed_at'] = Variable<int>(lastReviewedAt);
    }
    return map;
  }

  ReviewStatesCompanion toCompanion(bool nullToAbsent) {
    return ReviewStatesCompanion(
      profileId: Value(profileId),
      conceptId: Value(conceptId),
      proceduralMasteryPct: Value(proceduralMasteryPct),
      conceptualMasteryPct: Value(conceptualMasteryPct),
      fsrsStability: Value(fsrsStability),
      fsrsDifficulty: Value(fsrsDifficulty),
      fsrsReps: Value(fsrsReps),
      fsrsLapses: Value(fsrsLapses),
      nextReviewAt: nextReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReviewAt),
      lastReviewedAt: lastReviewedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastReviewedAt),
    );
  }

  factory ReviewStateRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewStateRow(
      profileId: serializer.fromJson<String>(json['profileId']),
      conceptId: serializer.fromJson<String>(json['conceptId']),
      proceduralMasteryPct:
          serializer.fromJson<double>(json['proceduralMasteryPct']),
      conceptualMasteryPct:
          serializer.fromJson<double>(json['conceptualMasteryPct']),
      fsrsStability: serializer.fromJson<double>(json['fsrsStability']),
      fsrsDifficulty: serializer.fromJson<double>(json['fsrsDifficulty']),
      fsrsReps: serializer.fromJson<int>(json['fsrsReps']),
      fsrsLapses: serializer.fromJson<int>(json['fsrsLapses']),
      nextReviewAt: serializer.fromJson<int?>(json['nextReviewAt']),
      lastReviewedAt: serializer.fromJson<int?>(json['lastReviewedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'conceptId': serializer.toJson<String>(conceptId),
      'proceduralMasteryPct': serializer.toJson<double>(proceduralMasteryPct),
      'conceptualMasteryPct': serializer.toJson<double>(conceptualMasteryPct),
      'fsrsStability': serializer.toJson<double>(fsrsStability),
      'fsrsDifficulty': serializer.toJson<double>(fsrsDifficulty),
      'fsrsReps': serializer.toJson<int>(fsrsReps),
      'fsrsLapses': serializer.toJson<int>(fsrsLapses),
      'nextReviewAt': serializer.toJson<int?>(nextReviewAt),
      'lastReviewedAt': serializer.toJson<int?>(lastReviewedAt),
    };
  }

  ReviewStateRow copyWith(
          {String? profileId,
          String? conceptId,
          double? proceduralMasteryPct,
          double? conceptualMasteryPct,
          double? fsrsStability,
          double? fsrsDifficulty,
          int? fsrsReps,
          int? fsrsLapses,
          Value<int?> nextReviewAt = const Value.absent(),
          Value<int?> lastReviewedAt = const Value.absent()}) =>
      ReviewStateRow(
        profileId: profileId ?? this.profileId,
        conceptId: conceptId ?? this.conceptId,
        proceduralMasteryPct: proceduralMasteryPct ?? this.proceduralMasteryPct,
        conceptualMasteryPct: conceptualMasteryPct ?? this.conceptualMasteryPct,
        fsrsStability: fsrsStability ?? this.fsrsStability,
        fsrsDifficulty: fsrsDifficulty ?? this.fsrsDifficulty,
        fsrsReps: fsrsReps ?? this.fsrsReps,
        fsrsLapses: fsrsLapses ?? this.fsrsLapses,
        nextReviewAt:
            nextReviewAt.present ? nextReviewAt.value : this.nextReviewAt,
        lastReviewedAt:
            lastReviewedAt.present ? lastReviewedAt.value : this.lastReviewedAt,
      );
  ReviewStateRow copyWithCompanion(ReviewStatesCompanion data) {
    return ReviewStateRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      proceduralMasteryPct: data.proceduralMasteryPct.present
          ? data.proceduralMasteryPct.value
          : this.proceduralMasteryPct,
      conceptualMasteryPct: data.conceptualMasteryPct.present
          ? data.conceptualMasteryPct.value
          : this.conceptualMasteryPct,
      fsrsStability: data.fsrsStability.present
          ? data.fsrsStability.value
          : this.fsrsStability,
      fsrsDifficulty: data.fsrsDifficulty.present
          ? data.fsrsDifficulty.value
          : this.fsrsDifficulty,
      fsrsReps: data.fsrsReps.present ? data.fsrsReps.value : this.fsrsReps,
      fsrsLapses:
          data.fsrsLapses.present ? data.fsrsLapses.value : this.fsrsLapses,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
      lastReviewedAt: data.lastReviewedAt.present
          ? data.lastReviewedAt.value
          : this.lastReviewedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewStateRow(')
          ..write('profileId: $profileId, ')
          ..write('conceptId: $conceptId, ')
          ..write('proceduralMasteryPct: $proceduralMasteryPct, ')
          ..write('conceptualMasteryPct: $conceptualMasteryPct, ')
          ..write('fsrsStability: $fsrsStability, ')
          ..write('fsrsDifficulty: $fsrsDifficulty, ')
          ..write('fsrsReps: $fsrsReps, ')
          ..write('fsrsLapses: $fsrsLapses, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('lastReviewedAt: $lastReviewedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      profileId,
      conceptId,
      proceduralMasteryPct,
      conceptualMasteryPct,
      fsrsStability,
      fsrsDifficulty,
      fsrsReps,
      fsrsLapses,
      nextReviewAt,
      lastReviewedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewStateRow &&
          other.profileId == this.profileId &&
          other.conceptId == this.conceptId &&
          other.proceduralMasteryPct == this.proceduralMasteryPct &&
          other.conceptualMasteryPct == this.conceptualMasteryPct &&
          other.fsrsStability == this.fsrsStability &&
          other.fsrsDifficulty == this.fsrsDifficulty &&
          other.fsrsReps == this.fsrsReps &&
          other.fsrsLapses == this.fsrsLapses &&
          other.nextReviewAt == this.nextReviewAt &&
          other.lastReviewedAt == this.lastReviewedAt);
}

class ReviewStatesCompanion extends UpdateCompanion<ReviewStateRow> {
  final Value<String> profileId;
  final Value<String> conceptId;
  final Value<double> proceduralMasteryPct;
  final Value<double> conceptualMasteryPct;
  final Value<double> fsrsStability;
  final Value<double> fsrsDifficulty;
  final Value<int> fsrsReps;
  final Value<int> fsrsLapses;
  final Value<int?> nextReviewAt;
  final Value<int?> lastReviewedAt;
  final Value<int> rowid;
  const ReviewStatesCompanion({
    this.profileId = const Value.absent(),
    this.conceptId = const Value.absent(),
    this.proceduralMasteryPct = const Value.absent(),
    this.conceptualMasteryPct = const Value.absent(),
    this.fsrsStability = const Value.absent(),
    this.fsrsDifficulty = const Value.absent(),
    this.fsrsReps = const Value.absent(),
    this.fsrsLapses = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewStatesCompanion.insert({
    required String profileId,
    required String conceptId,
    this.proceduralMasteryPct = const Value.absent(),
    this.conceptualMasteryPct = const Value.absent(),
    this.fsrsStability = const Value.absent(),
    this.fsrsDifficulty = const Value.absent(),
    this.fsrsReps = const Value.absent(),
    this.fsrsLapses = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.lastReviewedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        conceptId = Value(conceptId);
  static Insertable<ReviewStateRow> custom({
    Expression<String>? profileId,
    Expression<String>? conceptId,
    Expression<double>? proceduralMasteryPct,
    Expression<double>? conceptualMasteryPct,
    Expression<double>? fsrsStability,
    Expression<double>? fsrsDifficulty,
    Expression<int>? fsrsReps,
    Expression<int>? fsrsLapses,
    Expression<int>? nextReviewAt,
    Expression<int>? lastReviewedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (conceptId != null) 'concept_id': conceptId,
      if (proceduralMasteryPct != null)
        'procedural_mastery_pct': proceduralMasteryPct,
      if (conceptualMasteryPct != null)
        'conceptual_mastery_pct': conceptualMasteryPct,
      if (fsrsStability != null) 'fsrs_stability': fsrsStability,
      if (fsrsDifficulty != null) 'fsrs_difficulty': fsrsDifficulty,
      if (fsrsReps != null) 'fsrs_reps': fsrsReps,
      if (fsrsLapses != null) 'fsrs_lapses': fsrsLapses,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
      if (lastReviewedAt != null) 'last_reviewed_at': lastReviewedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewStatesCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? conceptId,
      Value<double>? proceduralMasteryPct,
      Value<double>? conceptualMasteryPct,
      Value<double>? fsrsStability,
      Value<double>? fsrsDifficulty,
      Value<int>? fsrsReps,
      Value<int>? fsrsLapses,
      Value<int?>? nextReviewAt,
      Value<int?>? lastReviewedAt,
      Value<int>? rowid}) {
    return ReviewStatesCompanion(
      profileId: profileId ?? this.profileId,
      conceptId: conceptId ?? this.conceptId,
      proceduralMasteryPct: proceduralMasteryPct ?? this.proceduralMasteryPct,
      conceptualMasteryPct: conceptualMasteryPct ?? this.conceptualMasteryPct,
      fsrsStability: fsrsStability ?? this.fsrsStability,
      fsrsDifficulty: fsrsDifficulty ?? this.fsrsDifficulty,
      fsrsReps: fsrsReps ?? this.fsrsReps,
      fsrsLapses: fsrsLapses ?? this.fsrsLapses,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (proceduralMasteryPct.present) {
      map['procedural_mastery_pct'] =
          Variable<double>(proceduralMasteryPct.value);
    }
    if (conceptualMasteryPct.present) {
      map['conceptual_mastery_pct'] =
          Variable<double>(conceptualMasteryPct.value);
    }
    if (fsrsStability.present) {
      map['fsrs_stability'] = Variable<double>(fsrsStability.value);
    }
    if (fsrsDifficulty.present) {
      map['fsrs_difficulty'] = Variable<double>(fsrsDifficulty.value);
    }
    if (fsrsReps.present) {
      map['fsrs_reps'] = Variable<int>(fsrsReps.value);
    }
    if (fsrsLapses.present) {
      map['fsrs_lapses'] = Variable<int>(fsrsLapses.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<int>(nextReviewAt.value);
    }
    if (lastReviewedAt.present) {
      map['last_reviewed_at'] = Variable<int>(lastReviewedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewStatesCompanion(')
          ..write('profileId: $profileId, ')
          ..write('conceptId: $conceptId, ')
          ..write('proceduralMasteryPct: $proceduralMasteryPct, ')
          ..write('conceptualMasteryPct: $conceptualMasteryPct, ')
          ..write('fsrsStability: $fsrsStability, ')
          ..write('fsrsDifficulty: $fsrsDifficulty, ')
          ..write('fsrsReps: $fsrsReps, ')
          ..write('fsrsLapses: $fsrsLapses, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('lastReviewedAt: $lastReviewedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PracticeTestRunsTable extends PracticeTestRuns
    with TableInfo<$PracticeTestRunsTable, PracticeTestRunRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PracticeTestRunsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _runIdMeta = const VerificationMeta('runId');
  @override
  late final GeneratedColumn<String> runId = GeneratedColumn<String>(
      'run_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  @override
  late final GeneratedColumnWithTypeConverter<PracticeSubtest, String> subtest =
      GeneratedColumn<String>('subtest', aliasedName, false,
              check: () => subtest.isIn(PracticeSubtest.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<PracticeSubtest>(
              $PracticeTestRunsTable.$convertersubtest);
  static const VerificationMeta _timeLimitMsMeta =
      const VerificationMeta('timeLimitMs');
  @override
  late final GeneratedColumn<int> timeLimitMs = GeneratedColumn<int>(
      'time_limit_ms', aliasedName, true,
      check: () => ComparableExpr(timeLimitMs).isBiggerThanValue(0),
      type: DriftSqlType.int,
      requiredDuringInsert: false);
  static const VerificationMeta _itemIdsJsonMeta =
      const VerificationMeta('itemIdsJson');
  @override
  late final GeneratedColumn<String> itemIdsJson = GeneratedColumn<String>(
      'item_ids_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _startedAtMeta =
      const VerificationMeta('startedAt');
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
      'started_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _finishedAtMeta =
      const VerificationMeta('finishedAt');
  @override
  late final GeneratedColumn<int> finishedAt = GeneratedColumn<int>(
      'finished_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [
        runId,
        profileId,
        subtest,
        timeLimitMs,
        itemIdsJson,
        startedAt,
        finishedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'practice_test_runs';
  @override
  VerificationContext validateIntegrity(Insertable<PracticeTestRunRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('run_id')) {
      context.handle(
          _runIdMeta, runId.isAcceptableOrUnknown(data['run_id']!, _runIdMeta));
    } else if (isInserting) {
      context.missing(_runIdMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('time_limit_ms')) {
      context.handle(
          _timeLimitMsMeta,
          timeLimitMs.isAcceptableOrUnknown(
              data['time_limit_ms']!, _timeLimitMsMeta));
    }
    if (data.containsKey('item_ids_json')) {
      context.handle(
          _itemIdsJsonMeta,
          itemIdsJson.isAcceptableOrUnknown(
              data['item_ids_json']!, _itemIdsJsonMeta));
    } else if (isInserting) {
      context.missing(_itemIdsJsonMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(_startedAtMeta,
          startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta));
    } else if (isInserting) {
      context.missing(_startedAtMeta);
    }
    if (data.containsKey('finished_at')) {
      context.handle(
          _finishedAtMeta,
          finishedAt.isAcceptableOrUnknown(
              data['finished_at']!, _finishedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {runId};
  @override
  PracticeTestRunRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PracticeTestRunRow(
      runId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}run_id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      subtest: $PracticeTestRunsTable.$convertersubtest.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}subtest'])!),
      timeLimitMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}time_limit_ms']),
      itemIdsJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_ids_json'])!,
      startedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}started_at'])!,
      finishedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}finished_at']),
    );
  }

  @override
  $PracticeTestRunsTable createAlias(String alias) {
    return $PracticeTestRunsTable(attachedDatabase, alias);
  }

  static TypeConverter<PracticeSubtest, String> $convertersubtest =
      PracticeSubtest.converter;
}

class PracticeTestRunRow extends DataClass
    implements Insertable<PracticeTestRunRow> {
  final String runId;
  final String profileId;
  final PracticeSubtest subtest;

  /// Limite de temps du test chronométré ; null = mode sans chronomètre.
  final int? timeLimitMs;

  /// Ordre des questions tirées : `["item_id", …]`.
  final String itemIdsJson;
  final int startedAt;
  final int? finishedAt;
  const PracticeTestRunRow(
      {required this.runId,
      required this.profileId,
      required this.subtest,
      this.timeLimitMs,
      required this.itemIdsJson,
      required this.startedAt,
      this.finishedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['run_id'] = Variable<String>(runId);
    map['profile_id'] = Variable<String>(profileId);
    {
      map['subtest'] = Variable<String>(
          $PracticeTestRunsTable.$convertersubtest.toSql(subtest));
    }
    if (!nullToAbsent || timeLimitMs != null) {
      map['time_limit_ms'] = Variable<int>(timeLimitMs);
    }
    map['item_ids_json'] = Variable<String>(itemIdsJson);
    map['started_at'] = Variable<int>(startedAt);
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<int>(finishedAt);
    }
    return map;
  }

  PracticeTestRunsCompanion toCompanion(bool nullToAbsent) {
    return PracticeTestRunsCompanion(
      runId: Value(runId),
      profileId: Value(profileId),
      subtest: Value(subtest),
      timeLimitMs: timeLimitMs == null && nullToAbsent
          ? const Value.absent()
          : Value(timeLimitMs),
      itemIdsJson: Value(itemIdsJson),
      startedAt: Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
    );
  }

  factory PracticeTestRunRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PracticeTestRunRow(
      runId: serializer.fromJson<String>(json['runId']),
      profileId: serializer.fromJson<String>(json['profileId']),
      subtest: serializer.fromJson<PracticeSubtest>(json['subtest']),
      timeLimitMs: serializer.fromJson<int?>(json['timeLimitMs']),
      itemIdsJson: serializer.fromJson<String>(json['itemIdsJson']),
      startedAt: serializer.fromJson<int>(json['startedAt']),
      finishedAt: serializer.fromJson<int?>(json['finishedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'runId': serializer.toJson<String>(runId),
      'profileId': serializer.toJson<String>(profileId),
      'subtest': serializer.toJson<PracticeSubtest>(subtest),
      'timeLimitMs': serializer.toJson<int?>(timeLimitMs),
      'itemIdsJson': serializer.toJson<String>(itemIdsJson),
      'startedAt': serializer.toJson<int>(startedAt),
      'finishedAt': serializer.toJson<int?>(finishedAt),
    };
  }

  PracticeTestRunRow copyWith(
          {String? runId,
          String? profileId,
          PracticeSubtest? subtest,
          Value<int?> timeLimitMs = const Value.absent(),
          String? itemIdsJson,
          int? startedAt,
          Value<int?> finishedAt = const Value.absent()}) =>
      PracticeTestRunRow(
        runId: runId ?? this.runId,
        profileId: profileId ?? this.profileId,
        subtest: subtest ?? this.subtest,
        timeLimitMs: timeLimitMs.present ? timeLimitMs.value : this.timeLimitMs,
        itemIdsJson: itemIdsJson ?? this.itemIdsJson,
        startedAt: startedAt ?? this.startedAt,
        finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
      );
  PracticeTestRunRow copyWithCompanion(PracticeTestRunsCompanion data) {
    return PracticeTestRunRow(
      runId: data.runId.present ? data.runId.value : this.runId,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      subtest: data.subtest.present ? data.subtest.value : this.subtest,
      timeLimitMs:
          data.timeLimitMs.present ? data.timeLimitMs.value : this.timeLimitMs,
      itemIdsJson:
          data.itemIdsJson.present ? data.itemIdsJson.value : this.itemIdsJson,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt:
          data.finishedAt.present ? data.finishedAt.value : this.finishedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PracticeTestRunRow(')
          ..write('runId: $runId, ')
          ..write('profileId: $profileId, ')
          ..write('subtest: $subtest, ')
          ..write('timeLimitMs: $timeLimitMs, ')
          ..write('itemIdsJson: $itemIdsJson, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(runId, profileId, subtest, timeLimitMs,
      itemIdsJson, startedAt, finishedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PracticeTestRunRow &&
          other.runId == this.runId &&
          other.profileId == this.profileId &&
          other.subtest == this.subtest &&
          other.timeLimitMs == this.timeLimitMs &&
          other.itemIdsJson == this.itemIdsJson &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt);
}

class PracticeTestRunsCompanion extends UpdateCompanion<PracticeTestRunRow> {
  final Value<String> runId;
  final Value<String> profileId;
  final Value<PracticeSubtest> subtest;
  final Value<int?> timeLimitMs;
  final Value<String> itemIdsJson;
  final Value<int> startedAt;
  final Value<int?> finishedAt;
  final Value<int> rowid;
  const PracticeTestRunsCompanion({
    this.runId = const Value.absent(),
    this.profileId = const Value.absent(),
    this.subtest = const Value.absent(),
    this.timeLimitMs = const Value.absent(),
    this.itemIdsJson = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PracticeTestRunsCompanion.insert({
    required String runId,
    required String profileId,
    required PracticeSubtest subtest,
    this.timeLimitMs = const Value.absent(),
    required String itemIdsJson,
    required int startedAt,
    this.finishedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : runId = Value(runId),
        profileId = Value(profileId),
        subtest = Value(subtest),
        itemIdsJson = Value(itemIdsJson),
        startedAt = Value(startedAt);
  static Insertable<PracticeTestRunRow> custom({
    Expression<String>? runId,
    Expression<String>? profileId,
    Expression<String>? subtest,
    Expression<int>? timeLimitMs,
    Expression<String>? itemIdsJson,
    Expression<int>? startedAt,
    Expression<int>? finishedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (runId != null) 'run_id': runId,
      if (profileId != null) 'profile_id': profileId,
      if (subtest != null) 'subtest': subtest,
      if (timeLimitMs != null) 'time_limit_ms': timeLimitMs,
      if (itemIdsJson != null) 'item_ids_json': itemIdsJson,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PracticeTestRunsCompanion copyWith(
      {Value<String>? runId,
      Value<String>? profileId,
      Value<PracticeSubtest>? subtest,
      Value<int?>? timeLimitMs,
      Value<String>? itemIdsJson,
      Value<int>? startedAt,
      Value<int?>? finishedAt,
      Value<int>? rowid}) {
    return PracticeTestRunsCompanion(
      runId: runId ?? this.runId,
      profileId: profileId ?? this.profileId,
      subtest: subtest ?? this.subtest,
      timeLimitMs: timeLimitMs ?? this.timeLimitMs,
      itemIdsJson: itemIdsJson ?? this.itemIdsJson,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (runId.present) {
      map['run_id'] = Variable<String>(runId.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (subtest.present) {
      map['subtest'] = Variable<String>(
          $PracticeTestRunsTable.$convertersubtest.toSql(subtest.value));
    }
    if (timeLimitMs.present) {
      map['time_limit_ms'] = Variable<int>(timeLimitMs.value);
    }
    if (itemIdsJson.present) {
      map['item_ids_json'] = Variable<String>(itemIdsJson.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<int>(finishedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PracticeTestRunsCompanion(')
          ..write('runId: $runId, ')
          ..write('profileId: $profileId, ')
          ..write('subtest: $subtest, ')
          ..write('timeLimitMs: $timeLimitMs, ')
          ..write('itemIdsJson: $itemIdsJson, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AttemptEventsTable extends AttemptEvents
    with TableInfo<$AttemptEventsTable, AttemptEventRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AttemptEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta =
      const VerificationMeta('eventId');
  @override
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
      'event_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
      'item_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES items (item_id) ON DELETE CASCADE'));
  static const VerificationMeta _stepIdMeta = const VerificationMeta('stepId');
  @override
  late final GeneratedColumn<String> stepId = GeneratedColumn<String>(
      'step_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _submittedBlocksJsonMeta =
      const VerificationMeta('submittedBlocksJson');
  @override
  late final GeneratedColumn<String> submittedBlocksJson =
      GeneratedColumn<String>('submitted_blocks_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isCorrectMeta =
      const VerificationMeta('isCorrect');
  @override
  late final GeneratedColumn<bool> isCorrect = GeneratedColumn<bool>(
      'is_correct', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_correct" IN (0, 1))'));
  static const VerificationMeta _detectedMisconceptionIdMeta =
      const VerificationMeta('detectedMisconceptionId');
  @override
  late final GeneratedColumn<String> detectedMisconceptionId =
      GeneratedColumn<String>('detected_misconception_id', aliasedName, true,
          type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _durationMsMeta =
      const VerificationMeta('durationMs');
  @override
  late final GeneratedColumn<int> durationMs = GeneratedColumn<int>(
      'duration_ms', aliasedName, false,
      check: () => ComparableExpr(durationMs).isBiggerOrEqualValue(0),
      type: DriftSqlType.int,
      requiredDuringInsert: true);
  static const VerificationMeta _isTutoredSessionMeta =
      const VerificationMeta('isTutoredSession');
  @override
  late final GeneratedColumn<bool> isTutoredSession = GeneratedColumn<bool>(
      'is_tutored_session', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_tutored_session" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _testRunIdMeta =
      const VerificationMeta('testRunId');
  @override
  late final GeneratedColumn<String> testRunId = GeneratedColumn<String>(
      'test_run_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES practice_test_runs (run_id) ON DELETE SET NULL'));
  @override
  List<GeneratedColumn> get $columns => [
        eventId,
        profileId,
        itemId,
        stepId,
        submittedBlocksJson,
        isCorrect,
        detectedMisconceptionId,
        durationMs,
        isTutoredSession,
        recordedAt,
        testRunId
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'attempt_events';
  @override
  VerificationContext validateIntegrity(Insertable<AttemptEventRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(_eventIdMeta,
          eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta));
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('step_id')) {
      context.handle(_stepIdMeta,
          stepId.isAcceptableOrUnknown(data['step_id']!, _stepIdMeta));
    } else if (isInserting) {
      context.missing(_stepIdMeta);
    }
    if (data.containsKey('submitted_blocks_json')) {
      context.handle(
          _submittedBlocksJsonMeta,
          submittedBlocksJson.isAcceptableOrUnknown(
              data['submitted_blocks_json']!, _submittedBlocksJsonMeta));
    } else if (isInserting) {
      context.missing(_submittedBlocksJsonMeta);
    }
    if (data.containsKey('is_correct')) {
      context.handle(_isCorrectMeta,
          isCorrect.isAcceptableOrUnknown(data['is_correct']!, _isCorrectMeta));
    } else if (isInserting) {
      context.missing(_isCorrectMeta);
    }
    if (data.containsKey('detected_misconception_id')) {
      context.handle(
          _detectedMisconceptionIdMeta,
          detectedMisconceptionId.isAcceptableOrUnknown(
              data['detected_misconception_id']!,
              _detectedMisconceptionIdMeta));
    }
    if (data.containsKey('duration_ms')) {
      context.handle(
          _durationMsMeta,
          durationMs.isAcceptableOrUnknown(
              data['duration_ms']!, _durationMsMeta));
    } else if (isInserting) {
      context.missing(_durationMsMeta);
    }
    if (data.containsKey('is_tutored_session')) {
      context.handle(
          _isTutoredSessionMeta,
          isTutoredSession.isAcceptableOrUnknown(
              data['is_tutored_session']!, _isTutoredSessionMeta));
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    if (data.containsKey('test_run_id')) {
      context.handle(
          _testRunIdMeta,
          testRunId.isAcceptableOrUnknown(
              data['test_run_id']!, _testRunIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId};
  @override
  AttemptEventRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AttemptEventRow(
      eventId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}event_id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      itemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_id'])!,
      stepId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}step_id'])!,
      submittedBlocksJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}submitted_blocks_json'])!,
      isCorrect: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_correct'])!,
      detectedMisconceptionId: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}detected_misconception_id']),
      durationMs: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}duration_ms'])!,
      isTutoredSession: attachedDatabase.typeMapping.read(
          DriftSqlType.bool, data['${effectivePrefix}is_tutored_session'])!,
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recorded_at'])!,
      testRunId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}test_run_id']),
    );
  }

  @override
  $AttemptEventsTable createAlias(String alias) {
    return $AttemptEventsTable(attachedDatabase, alias);
  }
}

class AttemptEventRow extends DataClass implements Insertable<AttemptEventRow> {
  final String eventId;
  final String profileId;
  final String itemId;
  final String stepId;
  final String submittedBlocksJson;
  final bool isCorrect;
  final String? detectedMisconceptionId;
  final int durationMs;
  final bool isTutoredSession;
  final int recordedAt;

  /// Test blanc auquel appartient la tentative (schéma 5) ; null hors test.
  final String? testRunId;
  const AttemptEventRow(
      {required this.eventId,
      required this.profileId,
      required this.itemId,
      required this.stepId,
      required this.submittedBlocksJson,
      required this.isCorrect,
      this.detectedMisconceptionId,
      required this.durationMs,
      required this.isTutoredSession,
      required this.recordedAt,
      this.testRunId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['profile_id'] = Variable<String>(profileId);
    map['item_id'] = Variable<String>(itemId);
    map['step_id'] = Variable<String>(stepId);
    map['submitted_blocks_json'] = Variable<String>(submittedBlocksJson);
    map['is_correct'] = Variable<bool>(isCorrect);
    if (!nullToAbsent || detectedMisconceptionId != null) {
      map['detected_misconception_id'] =
          Variable<String>(detectedMisconceptionId);
    }
    map['duration_ms'] = Variable<int>(durationMs);
    map['is_tutored_session'] = Variable<bool>(isTutoredSession);
    map['recorded_at'] = Variable<int>(recordedAt);
    if (!nullToAbsent || testRunId != null) {
      map['test_run_id'] = Variable<String>(testRunId);
    }
    return map;
  }

  AttemptEventsCompanion toCompanion(bool nullToAbsent) {
    return AttemptEventsCompanion(
      eventId: Value(eventId),
      profileId: Value(profileId),
      itemId: Value(itemId),
      stepId: Value(stepId),
      submittedBlocksJson: Value(submittedBlocksJson),
      isCorrect: Value(isCorrect),
      detectedMisconceptionId: detectedMisconceptionId == null && nullToAbsent
          ? const Value.absent()
          : Value(detectedMisconceptionId),
      durationMs: Value(durationMs),
      isTutoredSession: Value(isTutoredSession),
      recordedAt: Value(recordedAt),
      testRunId: testRunId == null && nullToAbsent
          ? const Value.absent()
          : Value(testRunId),
    );
  }

  factory AttemptEventRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AttemptEventRow(
      eventId: serializer.fromJson<String>(json['eventId']),
      profileId: serializer.fromJson<String>(json['profileId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      stepId: serializer.fromJson<String>(json['stepId']),
      submittedBlocksJson:
          serializer.fromJson<String>(json['submittedBlocksJson']),
      isCorrect: serializer.fromJson<bool>(json['isCorrect']),
      detectedMisconceptionId:
          serializer.fromJson<String?>(json['detectedMisconceptionId']),
      durationMs: serializer.fromJson<int>(json['durationMs']),
      isTutoredSession: serializer.fromJson<bool>(json['isTutoredSession']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
      testRunId: serializer.fromJson<String?>(json['testRunId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'eventId': serializer.toJson<String>(eventId),
      'profileId': serializer.toJson<String>(profileId),
      'itemId': serializer.toJson<String>(itemId),
      'stepId': serializer.toJson<String>(stepId),
      'submittedBlocksJson': serializer.toJson<String>(submittedBlocksJson),
      'isCorrect': serializer.toJson<bool>(isCorrect),
      'detectedMisconceptionId':
          serializer.toJson<String?>(detectedMisconceptionId),
      'durationMs': serializer.toJson<int>(durationMs),
      'isTutoredSession': serializer.toJson<bool>(isTutoredSession),
      'recordedAt': serializer.toJson<int>(recordedAt),
      'testRunId': serializer.toJson<String?>(testRunId),
    };
  }

  AttemptEventRow copyWith(
          {String? eventId,
          String? profileId,
          String? itemId,
          String? stepId,
          String? submittedBlocksJson,
          bool? isCorrect,
          Value<String?> detectedMisconceptionId = const Value.absent(),
          int? durationMs,
          bool? isTutoredSession,
          int? recordedAt,
          Value<String?> testRunId = const Value.absent()}) =>
      AttemptEventRow(
        eventId: eventId ?? this.eventId,
        profileId: profileId ?? this.profileId,
        itemId: itemId ?? this.itemId,
        stepId: stepId ?? this.stepId,
        submittedBlocksJson: submittedBlocksJson ?? this.submittedBlocksJson,
        isCorrect: isCorrect ?? this.isCorrect,
        detectedMisconceptionId: detectedMisconceptionId.present
            ? detectedMisconceptionId.value
            : this.detectedMisconceptionId,
        durationMs: durationMs ?? this.durationMs,
        isTutoredSession: isTutoredSession ?? this.isTutoredSession,
        recordedAt: recordedAt ?? this.recordedAt,
        testRunId: testRunId.present ? testRunId.value : this.testRunId,
      );
  AttemptEventRow copyWithCompanion(AttemptEventsCompanion data) {
    return AttemptEventRow(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      stepId: data.stepId.present ? data.stepId.value : this.stepId,
      submittedBlocksJson: data.submittedBlocksJson.present
          ? data.submittedBlocksJson.value
          : this.submittedBlocksJson,
      isCorrect: data.isCorrect.present ? data.isCorrect.value : this.isCorrect,
      detectedMisconceptionId: data.detectedMisconceptionId.present
          ? data.detectedMisconceptionId.value
          : this.detectedMisconceptionId,
      durationMs:
          data.durationMs.present ? data.durationMs.value : this.durationMs,
      isTutoredSession: data.isTutoredSession.present
          ? data.isTutoredSession.value
          : this.isTutoredSession,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
      testRunId: data.testRunId.present ? data.testRunId.value : this.testRunId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AttemptEventRow(')
          ..write('eventId: $eventId, ')
          ..write('profileId: $profileId, ')
          ..write('itemId: $itemId, ')
          ..write('stepId: $stepId, ')
          ..write('submittedBlocksJson: $submittedBlocksJson, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('detectedMisconceptionId: $detectedMisconceptionId, ')
          ..write('durationMs: $durationMs, ')
          ..write('isTutoredSession: $isTutoredSession, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('testRunId: $testRunId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      eventId,
      profileId,
      itemId,
      stepId,
      submittedBlocksJson,
      isCorrect,
      detectedMisconceptionId,
      durationMs,
      isTutoredSession,
      recordedAt,
      testRunId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AttemptEventRow &&
          other.eventId == this.eventId &&
          other.profileId == this.profileId &&
          other.itemId == this.itemId &&
          other.stepId == this.stepId &&
          other.submittedBlocksJson == this.submittedBlocksJson &&
          other.isCorrect == this.isCorrect &&
          other.detectedMisconceptionId == this.detectedMisconceptionId &&
          other.durationMs == this.durationMs &&
          other.isTutoredSession == this.isTutoredSession &&
          other.recordedAt == this.recordedAt &&
          other.testRunId == this.testRunId);
}

class AttemptEventsCompanion extends UpdateCompanion<AttemptEventRow> {
  final Value<String> eventId;
  final Value<String> profileId;
  final Value<String> itemId;
  final Value<String> stepId;
  final Value<String> submittedBlocksJson;
  final Value<bool> isCorrect;
  final Value<String?> detectedMisconceptionId;
  final Value<int> durationMs;
  final Value<bool> isTutoredSession;
  final Value<int> recordedAt;
  final Value<String?> testRunId;
  final Value<int> rowid;
  const AttemptEventsCompanion({
    this.eventId = const Value.absent(),
    this.profileId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.stepId = const Value.absent(),
    this.submittedBlocksJson = const Value.absent(),
    this.isCorrect = const Value.absent(),
    this.detectedMisconceptionId = const Value.absent(),
    this.durationMs = const Value.absent(),
    this.isTutoredSession = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.testRunId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AttemptEventsCompanion.insert({
    required String eventId,
    required String profileId,
    required String itemId,
    required String stepId,
    required String submittedBlocksJson,
    required bool isCorrect,
    this.detectedMisconceptionId = const Value.absent(),
    required int durationMs,
    this.isTutoredSession = const Value.absent(),
    required int recordedAt,
    this.testRunId = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : eventId = Value(eventId),
        profileId = Value(profileId),
        itemId = Value(itemId),
        stepId = Value(stepId),
        submittedBlocksJson = Value(submittedBlocksJson),
        isCorrect = Value(isCorrect),
        durationMs = Value(durationMs),
        recordedAt = Value(recordedAt);
  static Insertable<AttemptEventRow> custom({
    Expression<String>? eventId,
    Expression<String>? profileId,
    Expression<String>? itemId,
    Expression<String>? stepId,
    Expression<String>? submittedBlocksJson,
    Expression<bool>? isCorrect,
    Expression<String>? detectedMisconceptionId,
    Expression<int>? durationMs,
    Expression<bool>? isTutoredSession,
    Expression<int>? recordedAt,
    Expression<String>? testRunId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (profileId != null) 'profile_id': profileId,
      if (itemId != null) 'item_id': itemId,
      if (stepId != null) 'step_id': stepId,
      if (submittedBlocksJson != null)
        'submitted_blocks_json': submittedBlocksJson,
      if (isCorrect != null) 'is_correct': isCorrect,
      if (detectedMisconceptionId != null)
        'detected_misconception_id': detectedMisconceptionId,
      if (durationMs != null) 'duration_ms': durationMs,
      if (isTutoredSession != null) 'is_tutored_session': isTutoredSession,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (testRunId != null) 'test_run_id': testRunId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AttemptEventsCompanion copyWith(
      {Value<String>? eventId,
      Value<String>? profileId,
      Value<String>? itemId,
      Value<String>? stepId,
      Value<String>? submittedBlocksJson,
      Value<bool>? isCorrect,
      Value<String?>? detectedMisconceptionId,
      Value<int>? durationMs,
      Value<bool>? isTutoredSession,
      Value<int>? recordedAt,
      Value<String?>? testRunId,
      Value<int>? rowid}) {
    return AttemptEventsCompanion(
      eventId: eventId ?? this.eventId,
      profileId: profileId ?? this.profileId,
      itemId: itemId ?? this.itemId,
      stepId: stepId ?? this.stepId,
      submittedBlocksJson: submittedBlocksJson ?? this.submittedBlocksJson,
      isCorrect: isCorrect ?? this.isCorrect,
      detectedMisconceptionId:
          detectedMisconceptionId ?? this.detectedMisconceptionId,
      durationMs: durationMs ?? this.durationMs,
      isTutoredSession: isTutoredSession ?? this.isTutoredSession,
      recordedAt: recordedAt ?? this.recordedAt,
      testRunId: testRunId ?? this.testRunId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (stepId.present) {
      map['step_id'] = Variable<String>(stepId.value);
    }
    if (submittedBlocksJson.present) {
      map['submitted_blocks_json'] =
          Variable<String>(submittedBlocksJson.value);
    }
    if (isCorrect.present) {
      map['is_correct'] = Variable<bool>(isCorrect.value);
    }
    if (detectedMisconceptionId.present) {
      map['detected_misconception_id'] =
          Variable<String>(detectedMisconceptionId.value);
    }
    if (durationMs.present) {
      map['duration_ms'] = Variable<int>(durationMs.value);
    }
    if (isTutoredSession.present) {
      map['is_tutored_session'] = Variable<bool>(isTutoredSession.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (testRunId.present) {
      map['test_run_id'] = Variable<String>(testRunId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AttemptEventsCompanion(')
          ..write('eventId: $eventId, ')
          ..write('profileId: $profileId, ')
          ..write('itemId: $itemId, ')
          ..write('stepId: $stepId, ')
          ..write('submittedBlocksJson: $submittedBlocksJson, ')
          ..write('isCorrect: $isCorrect, ')
          ..write('detectedMisconceptionId: $detectedMisconceptionId, ')
          ..write('durationMs: $durationMs, ')
          ..write('isTutoredSession: $isTutoredSession, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('testRunId: $testRunId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ContentFeedbackTable extends ContentFeedback
    with TableInfo<$ContentFeedbackTable, ContentFeedbackRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContentFeedbackTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _feedbackIdMeta =
      const VerificationMeta('feedbackId');
  @override
  late final GeneratedColumn<String> feedbackId = GeneratedColumn<String>(
      'feedback_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  static const VerificationMeta _targetKeyMeta =
      const VerificationMeta('targetKey');
  @override
  late final GeneratedColumn<String> targetKey = GeneratedColumn<String>(
      'target_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
      'item_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES items (item_id) ON DELETE CASCADE'));
  static const VerificationMeta _conceptIdMeta =
      const VerificationMeta('conceptId');
  @override
  late final GeneratedColumn<String> conceptId = GeneratedColumn<String>(
      'concept_id', aliasedName, true,
      type: DriftSqlType.string,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES concepts (concept_id) ON DELETE CASCADE'));
  @override
  late final GeneratedColumnWithTypeConverter<FeedbackKind, String> kind =
      GeneratedColumn<String>('kind', aliasedName, false,
              check: () => kind.isIn(FeedbackKind.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<FeedbackKind>($ContentFeedbackTable.$converterkind);
  static const VerificationMeta _commentMeta =
      const VerificationMeta('comment');
  @override
  late final GeneratedColumn<String> comment = GeneratedColumn<String>(
      'comment', aliasedName, true,
      check: () => ComparableExpr(comment.length)
          .isSmallerOrEqualValue(feedbackCommentMaxLength),
      type: DriftSqlType.string,
      requiredDuringInsert: false);
  static const VerificationMeta _recordedAtMeta =
      const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<int> recordedAt = GeneratedColumn<int>(
      'recorded_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        feedbackId,
        profileId,
        targetKey,
        itemId,
        conceptId,
        kind,
        comment,
        recordedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'content_feedback';
  @override
  VerificationContext validateIntegrity(Insertable<ContentFeedbackRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('feedback_id')) {
      context.handle(
          _feedbackIdMeta,
          feedbackId.isAcceptableOrUnknown(
              data['feedback_id']!, _feedbackIdMeta));
    } else if (isInserting) {
      context.missing(_feedbackIdMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('target_key')) {
      context.handle(_targetKeyMeta,
          targetKey.isAcceptableOrUnknown(data['target_key']!, _targetKeyMeta));
    } else if (isInserting) {
      context.missing(_targetKeyMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    }
    if (data.containsKey('concept_id')) {
      context.handle(_conceptIdMeta,
          conceptId.isAcceptableOrUnknown(data['concept_id']!, _conceptIdMeta));
    }
    if (data.containsKey('comment')) {
      context.handle(_commentMeta,
          comment.isAcceptableOrUnknown(data['comment']!, _commentMeta));
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
          _recordedAtMeta,
          recordedAt.isAcceptableOrUnknown(
              data['recorded_at']!, _recordedAtMeta));
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {feedbackId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {profileId, targetKey},
      ];
  @override
  ContentFeedbackRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContentFeedbackRow(
      feedbackId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}feedback_id'])!,
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      targetKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}target_key'])!,
      itemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_id']),
      conceptId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}concept_id']),
      kind: $ContentFeedbackTable.$converterkind.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kind'])!),
      comment: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}comment']),
      recordedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}recorded_at'])!,
    );
  }

  @override
  $ContentFeedbackTable createAlias(String alias) {
    return $ContentFeedbackTable(attachedDatabase, alias);
  }

  static TypeConverter<FeedbackKind, String> $converterkind =
      FeedbackKind.converter;
}

class ContentFeedbackRow extends DataClass
    implements Insertable<ContentFeedbackRow> {
  final String feedbackId;
  final String profileId;

  /// `item:<item_id>` ou `lesson:<concept_id>` (unicité par profil).
  final String targetKey;
  final String? itemId;
  final String? conceptId;
  final FeedbackKind kind;
  final String? comment;
  final int recordedAt;
  const ContentFeedbackRow(
      {required this.feedbackId,
      required this.profileId,
      required this.targetKey,
      this.itemId,
      this.conceptId,
      required this.kind,
      this.comment,
      required this.recordedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['feedback_id'] = Variable<String>(feedbackId);
    map['profile_id'] = Variable<String>(profileId);
    map['target_key'] = Variable<String>(targetKey);
    if (!nullToAbsent || itemId != null) {
      map['item_id'] = Variable<String>(itemId);
    }
    if (!nullToAbsent || conceptId != null) {
      map['concept_id'] = Variable<String>(conceptId);
    }
    {
      map['kind'] =
          Variable<String>($ContentFeedbackTable.$converterkind.toSql(kind));
    }
    if (!nullToAbsent || comment != null) {
      map['comment'] = Variable<String>(comment);
    }
    map['recorded_at'] = Variable<int>(recordedAt);
    return map;
  }

  ContentFeedbackCompanion toCompanion(bool nullToAbsent) {
    return ContentFeedbackCompanion(
      feedbackId: Value(feedbackId),
      profileId: Value(profileId),
      targetKey: Value(targetKey),
      itemId:
          itemId == null && nullToAbsent ? const Value.absent() : Value(itemId),
      conceptId: conceptId == null && nullToAbsent
          ? const Value.absent()
          : Value(conceptId),
      kind: Value(kind),
      comment: comment == null && nullToAbsent
          ? const Value.absent()
          : Value(comment),
      recordedAt: Value(recordedAt),
    );
  }

  factory ContentFeedbackRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContentFeedbackRow(
      feedbackId: serializer.fromJson<String>(json['feedbackId']),
      profileId: serializer.fromJson<String>(json['profileId']),
      targetKey: serializer.fromJson<String>(json['targetKey']),
      itemId: serializer.fromJson<String?>(json['itemId']),
      conceptId: serializer.fromJson<String?>(json['conceptId']),
      kind: serializer.fromJson<FeedbackKind>(json['kind']),
      comment: serializer.fromJson<String?>(json['comment']),
      recordedAt: serializer.fromJson<int>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'feedbackId': serializer.toJson<String>(feedbackId),
      'profileId': serializer.toJson<String>(profileId),
      'targetKey': serializer.toJson<String>(targetKey),
      'itemId': serializer.toJson<String?>(itemId),
      'conceptId': serializer.toJson<String?>(conceptId),
      'kind': serializer.toJson<FeedbackKind>(kind),
      'comment': serializer.toJson<String?>(comment),
      'recordedAt': serializer.toJson<int>(recordedAt),
    };
  }

  ContentFeedbackRow copyWith(
          {String? feedbackId,
          String? profileId,
          String? targetKey,
          Value<String?> itemId = const Value.absent(),
          Value<String?> conceptId = const Value.absent(),
          FeedbackKind? kind,
          Value<String?> comment = const Value.absent(),
          int? recordedAt}) =>
      ContentFeedbackRow(
        feedbackId: feedbackId ?? this.feedbackId,
        profileId: profileId ?? this.profileId,
        targetKey: targetKey ?? this.targetKey,
        itemId: itemId.present ? itemId.value : this.itemId,
        conceptId: conceptId.present ? conceptId.value : this.conceptId,
        kind: kind ?? this.kind,
        comment: comment.present ? comment.value : this.comment,
        recordedAt: recordedAt ?? this.recordedAt,
      );
  ContentFeedbackRow copyWithCompanion(ContentFeedbackCompanion data) {
    return ContentFeedbackRow(
      feedbackId:
          data.feedbackId.present ? data.feedbackId.value : this.feedbackId,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      targetKey: data.targetKey.present ? data.targetKey.value : this.targetKey,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      conceptId: data.conceptId.present ? data.conceptId.value : this.conceptId,
      kind: data.kind.present ? data.kind.value : this.kind,
      comment: data.comment.present ? data.comment.value : this.comment,
      recordedAt:
          data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContentFeedbackRow(')
          ..write('feedbackId: $feedbackId, ')
          ..write('profileId: $profileId, ')
          ..write('targetKey: $targetKey, ')
          ..write('itemId: $itemId, ')
          ..write('conceptId: $conceptId, ')
          ..write('kind: $kind, ')
          ..write('comment: $comment, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(feedbackId, profileId, targetKey, itemId,
      conceptId, kind, comment, recordedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContentFeedbackRow &&
          other.feedbackId == this.feedbackId &&
          other.profileId == this.profileId &&
          other.targetKey == this.targetKey &&
          other.itemId == this.itemId &&
          other.conceptId == this.conceptId &&
          other.kind == this.kind &&
          other.comment == this.comment &&
          other.recordedAt == this.recordedAt);
}

class ContentFeedbackCompanion extends UpdateCompanion<ContentFeedbackRow> {
  final Value<String> feedbackId;
  final Value<String> profileId;
  final Value<String> targetKey;
  final Value<String?> itemId;
  final Value<String?> conceptId;
  final Value<FeedbackKind> kind;
  final Value<String?> comment;
  final Value<int> recordedAt;
  final Value<int> rowid;
  const ContentFeedbackCompanion({
    this.feedbackId = const Value.absent(),
    this.profileId = const Value.absent(),
    this.targetKey = const Value.absent(),
    this.itemId = const Value.absent(),
    this.conceptId = const Value.absent(),
    this.kind = const Value.absent(),
    this.comment = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ContentFeedbackCompanion.insert({
    required String feedbackId,
    required String profileId,
    required String targetKey,
    this.itemId = const Value.absent(),
    this.conceptId = const Value.absent(),
    required FeedbackKind kind,
    this.comment = const Value.absent(),
    required int recordedAt,
    this.rowid = const Value.absent(),
  })  : feedbackId = Value(feedbackId),
        profileId = Value(profileId),
        targetKey = Value(targetKey),
        kind = Value(kind),
        recordedAt = Value(recordedAt);
  static Insertable<ContentFeedbackRow> custom({
    Expression<String>? feedbackId,
    Expression<String>? profileId,
    Expression<String>? targetKey,
    Expression<String>? itemId,
    Expression<String>? conceptId,
    Expression<String>? kind,
    Expression<String>? comment,
    Expression<int>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (feedbackId != null) 'feedback_id': feedbackId,
      if (profileId != null) 'profile_id': profileId,
      if (targetKey != null) 'target_key': targetKey,
      if (itemId != null) 'item_id': itemId,
      if (conceptId != null) 'concept_id': conceptId,
      if (kind != null) 'kind': kind,
      if (comment != null) 'comment': comment,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ContentFeedbackCompanion copyWith(
      {Value<String>? feedbackId,
      Value<String>? profileId,
      Value<String>? targetKey,
      Value<String?>? itemId,
      Value<String?>? conceptId,
      Value<FeedbackKind>? kind,
      Value<String?>? comment,
      Value<int>? recordedAt,
      Value<int>? rowid}) {
    return ContentFeedbackCompanion(
      feedbackId: feedbackId ?? this.feedbackId,
      profileId: profileId ?? this.profileId,
      targetKey: targetKey ?? this.targetKey,
      itemId: itemId ?? this.itemId,
      conceptId: conceptId ?? this.conceptId,
      kind: kind ?? this.kind,
      comment: comment ?? this.comment,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (feedbackId.present) {
      map['feedback_id'] = Variable<String>(feedbackId.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (targetKey.present) {
      map['target_key'] = Variable<String>(targetKey.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (conceptId.present) {
      map['concept_id'] = Variable<String>(conceptId.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(
          $ContentFeedbackTable.$converterkind.toSql(kind.value));
    }
    if (comment.present) {
      map['comment'] = Variable<String>(comment.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<int>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContentFeedbackCompanion(')
          ..write('feedbackId: $feedbackId, ')
          ..write('profileId: $profileId, ')
          ..write('targetKey: $targetKey, ')
          ..write('itemId: $itemId, ')
          ..write('conceptId: $conceptId, ')
          ..write('kind: $kind, ')
          ..write('comment: $comment, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActiveSessionSnapshotsTable extends ActiveSessionSnapshots
    with TableInfo<$ActiveSessionSnapshotsTable, ActiveSessionSnapshotRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveSessionSnapshotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta =
      const VerificationMeta('profileId');
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
      'profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<String> itemId = GeneratedColumn<String>(
      'item_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES items (item_id) ON DELETE CASCADE'));
  static const VerificationMeta _currentStepIndexMeta =
      const VerificationMeta('currentStepIndex');
  @override
  late final GeneratedColumn<int> currentStepIndex = GeneratedColumn<int>(
      'current_step_index', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  static const VerificationMeta _serializedStateJsonMeta =
      const VerificationMeta('serializedStateJson');
  @override
  late final GeneratedColumn<String> serializedStateJson =
      GeneratedColumn<String>('serialized_state_json', aliasedName, false,
          type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [profileId, itemId, currentStepIndex, serializedStateJson, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_session_snapshots';
  @override
  VerificationContext validateIntegrity(
      Insertable<ActiveSessionSnapshotRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(_profileIdMeta,
          profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta));
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta,
          itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('current_step_index')) {
      context.handle(
          _currentStepIndexMeta,
          currentStepIndex.isAcceptableOrUnknown(
              data['current_step_index']!, _currentStepIndexMeta));
    }
    if (data.containsKey('serialized_state_json')) {
      context.handle(
          _serializedStateJsonMeta,
          serializedStateJson.isAcceptableOrUnknown(
              data['serialized_state_json']!, _serializedStateJsonMeta));
    } else if (isInserting) {
      context.missing(_serializedStateJsonMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {profileId};
  @override
  ActiveSessionSnapshotRow map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveSessionSnapshotRow(
      profileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}profile_id'])!,
      itemId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}item_id'])!,
      currentStepIndex: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}current_step_index'])!,
      serializedStateJson: attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}serialized_state_json'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ActiveSessionSnapshotsTable createAlias(String alias) {
    return $ActiveSessionSnapshotsTable(attachedDatabase, alias);
  }
}

class ActiveSessionSnapshotRow extends DataClass
    implements Insertable<ActiveSessionSnapshotRow> {
  final String profileId;
  final String itemId;
  final int currentStepIndex;
  final String serializedStateJson;
  final int updatedAt;
  const ActiveSessionSnapshotRow(
      {required this.profileId,
      required this.itemId,
      required this.currentStepIndex,
      required this.serializedStateJson,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['item_id'] = Variable<String>(itemId);
    map['current_step_index'] = Variable<int>(currentStepIndex);
    map['serialized_state_json'] = Variable<String>(serializedStateJson);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ActiveSessionSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return ActiveSessionSnapshotsCompanion(
      profileId: Value(profileId),
      itemId: Value(itemId),
      currentStepIndex: Value(currentStepIndex),
      serializedStateJson: Value(serializedStateJson),
      updatedAt: Value(updatedAt),
    );
  }

  factory ActiveSessionSnapshotRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveSessionSnapshotRow(
      profileId: serializer.fromJson<String>(json['profileId']),
      itemId: serializer.fromJson<String>(json['itemId']),
      currentStepIndex: serializer.fromJson<int>(json['currentStepIndex']),
      serializedStateJson:
          serializer.fromJson<String>(json['serializedStateJson']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'itemId': serializer.toJson<String>(itemId),
      'currentStepIndex': serializer.toJson<int>(currentStepIndex),
      'serializedStateJson': serializer.toJson<String>(serializedStateJson),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ActiveSessionSnapshotRow copyWith(
          {String? profileId,
          String? itemId,
          int? currentStepIndex,
          String? serializedStateJson,
          int? updatedAt}) =>
      ActiveSessionSnapshotRow(
        profileId: profileId ?? this.profileId,
        itemId: itemId ?? this.itemId,
        currentStepIndex: currentStepIndex ?? this.currentStepIndex,
        serializedStateJson: serializedStateJson ?? this.serializedStateJson,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  ActiveSessionSnapshotRow copyWithCompanion(
      ActiveSessionSnapshotsCompanion data) {
    return ActiveSessionSnapshotRow(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      currentStepIndex: data.currentStepIndex.present
          ? data.currentStepIndex.value
          : this.currentStepIndex,
      serializedStateJson: data.serializedStateJson.present
          ? data.serializedStateJson.value
          : this.serializedStateJson,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionSnapshotRow(')
          ..write('profileId: $profileId, ')
          ..write('itemId: $itemId, ')
          ..write('currentStepIndex: $currentStepIndex, ')
          ..write('serializedStateJson: $serializedStateJson, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      profileId, itemId, currentStepIndex, serializedStateJson, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveSessionSnapshotRow &&
          other.profileId == this.profileId &&
          other.itemId == this.itemId &&
          other.currentStepIndex == this.currentStepIndex &&
          other.serializedStateJson == this.serializedStateJson &&
          other.updatedAt == this.updatedAt);
}

class ActiveSessionSnapshotsCompanion
    extends UpdateCompanion<ActiveSessionSnapshotRow> {
  final Value<String> profileId;
  final Value<String> itemId;
  final Value<int> currentStepIndex;
  final Value<String> serializedStateJson;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ActiveSessionSnapshotsCompanion({
    this.profileId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.currentStepIndex = const Value.absent(),
    this.serializedStateJson = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ActiveSessionSnapshotsCompanion.insert({
    required String profileId,
    required String itemId,
    this.currentStepIndex = const Value.absent(),
    required String serializedStateJson,
    required int updatedAt,
    this.rowid = const Value.absent(),
  })  : profileId = Value(profileId),
        itemId = Value(itemId),
        serializedStateJson = Value(serializedStateJson),
        updatedAt = Value(updatedAt);
  static Insertable<ActiveSessionSnapshotRow> custom({
    Expression<String>? profileId,
    Expression<String>? itemId,
    Expression<int>? currentStepIndex,
    Expression<String>? serializedStateJson,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (itemId != null) 'item_id': itemId,
      if (currentStepIndex != null) 'current_step_index': currentStepIndex,
      if (serializedStateJson != null)
        'serialized_state_json': serializedStateJson,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ActiveSessionSnapshotsCompanion copyWith(
      {Value<String>? profileId,
      Value<String>? itemId,
      Value<int>? currentStepIndex,
      Value<String>? serializedStateJson,
      Value<int>? updatedAt,
      Value<int>? rowid}) {
    return ActiveSessionSnapshotsCompanion(
      profileId: profileId ?? this.profileId,
      itemId: itemId ?? this.itemId,
      currentStepIndex: currentStepIndex ?? this.currentStepIndex,
      serializedStateJson: serializedStateJson ?? this.serializedStateJson,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<String>(itemId.value);
    }
    if (currentStepIndex.present) {
      map['current_step_index'] = Variable<int>(currentStepIndex.value);
    }
    if (serializedStateJson.present) {
      map['serialized_state_json'] =
          Variable<String>(serializedStateJson.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionSnapshotsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('itemId: $itemId, ')
          ..write('currentStepIndex: $currentStepIndex, ')
          ..write('serializedStateJson: $serializedStateJson, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KudosTable extends Kudos with TableInfo<$KudosTable, KudosRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KudosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kudosIdMeta =
      const VerificationMeta('kudosId');
  @override
  late final GeneratedColumn<String> kudosId = GeneratedColumn<String>(
      'kudos_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _fromProfileIdMeta =
      const VerificationMeta('fromProfileId');
  @override
  late final GeneratedColumn<String> fromProfileId = GeneratedColumn<String>(
      'from_profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  static const VerificationMeta _toProfileIdMeta =
      const VerificationMeta('toProfileId');
  @override
  late final GeneratedColumn<String> toProfileId = GeneratedColumn<String>(
      'to_profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  @override
  late final GeneratedColumnWithTypeConverter<KudosMessage, String> message =
      GeneratedColumn<String>('message', aliasedName, false,
              check: () => message.isIn(KudosMessage.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<KudosMessage>($KudosTable.$convertermessage);
  static const VerificationMeta _sentAtMeta = const VerificationMeta('sentAt');
  @override
  late final GeneratedColumn<int> sentAt = GeneratedColumn<int>(
      'sent_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _seenAtMeta = const VerificationMeta('seenAt');
  @override
  late final GeneratedColumn<int> seenAt = GeneratedColumn<int>(
      'seen_at', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [kudosId, fromProfileId, toProfileId, message, sentAt, seenAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kudos';
  @override
  VerificationContext validateIntegrity(Insertable<KudosRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kudos_id')) {
      context.handle(_kudosIdMeta,
          kudosId.isAcceptableOrUnknown(data['kudos_id']!, _kudosIdMeta));
    } else if (isInserting) {
      context.missing(_kudosIdMeta);
    }
    if (data.containsKey('from_profile_id')) {
      context.handle(
          _fromProfileIdMeta,
          fromProfileId.isAcceptableOrUnknown(
              data['from_profile_id']!, _fromProfileIdMeta));
    } else if (isInserting) {
      context.missing(_fromProfileIdMeta);
    }
    if (data.containsKey('to_profile_id')) {
      context.handle(
          _toProfileIdMeta,
          toProfileId.isAcceptableOrUnknown(
              data['to_profile_id']!, _toProfileIdMeta));
    } else if (isInserting) {
      context.missing(_toProfileIdMeta);
    }
    if (data.containsKey('sent_at')) {
      context.handle(_sentAtMeta,
          sentAt.isAcceptableOrUnknown(data['sent_at']!, _sentAtMeta));
    } else if (isInserting) {
      context.missing(_sentAtMeta);
    }
    if (data.containsKey('seen_at')) {
      context.handle(_seenAtMeta,
          seenAt.isAcceptableOrUnknown(data['seen_at']!, _seenAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kudosId};
  @override
  KudosRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KudosRow(
      kudosId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}kudos_id'])!,
      fromProfileId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}from_profile_id'])!,
      toProfileId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}to_profile_id'])!,
      message: $KudosTable.$convertermessage.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}message'])!),
      sentAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}sent_at'])!,
      seenAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}seen_at']),
    );
  }

  @override
  $KudosTable createAlias(String alias) {
    return $KudosTable(attachedDatabase, alias);
  }

  static TypeConverter<KudosMessage, String> $convertermessage =
      KudosMessage.converter;
}

class KudosRow extends DataClass implements Insertable<KudosRow> {
  final String kudosId;
  final String fromProfileId;
  final String toProfileId;
  final KudosMessage message;
  final int sentAt;
  final int? seenAt;
  const KudosRow(
      {required this.kudosId,
      required this.fromProfileId,
      required this.toProfileId,
      required this.message,
      required this.sentAt,
      this.seenAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kudos_id'] = Variable<String>(kudosId);
    map['from_profile_id'] = Variable<String>(fromProfileId);
    map['to_profile_id'] = Variable<String>(toProfileId);
    {
      map['message'] =
          Variable<String>($KudosTable.$convertermessage.toSql(message));
    }
    map['sent_at'] = Variable<int>(sentAt);
    if (!nullToAbsent || seenAt != null) {
      map['seen_at'] = Variable<int>(seenAt);
    }
    return map;
  }

  KudosCompanion toCompanion(bool nullToAbsent) {
    return KudosCompanion(
      kudosId: Value(kudosId),
      fromProfileId: Value(fromProfileId),
      toProfileId: Value(toProfileId),
      message: Value(message),
      sentAt: Value(sentAt),
      seenAt:
          seenAt == null && nullToAbsent ? const Value.absent() : Value(seenAt),
    );
  }

  factory KudosRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KudosRow(
      kudosId: serializer.fromJson<String>(json['kudosId']),
      fromProfileId: serializer.fromJson<String>(json['fromProfileId']),
      toProfileId: serializer.fromJson<String>(json['toProfileId']),
      message: serializer.fromJson<KudosMessage>(json['message']),
      sentAt: serializer.fromJson<int>(json['sentAt']),
      seenAt: serializer.fromJson<int?>(json['seenAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kudosId': serializer.toJson<String>(kudosId),
      'fromProfileId': serializer.toJson<String>(fromProfileId),
      'toProfileId': serializer.toJson<String>(toProfileId),
      'message': serializer.toJson<KudosMessage>(message),
      'sentAt': serializer.toJson<int>(sentAt),
      'seenAt': serializer.toJson<int?>(seenAt),
    };
  }

  KudosRow copyWith(
          {String? kudosId,
          String? fromProfileId,
          String? toProfileId,
          KudosMessage? message,
          int? sentAt,
          Value<int?> seenAt = const Value.absent()}) =>
      KudosRow(
        kudosId: kudosId ?? this.kudosId,
        fromProfileId: fromProfileId ?? this.fromProfileId,
        toProfileId: toProfileId ?? this.toProfileId,
        message: message ?? this.message,
        sentAt: sentAt ?? this.sentAt,
        seenAt: seenAt.present ? seenAt.value : this.seenAt,
      );
  KudosRow copyWithCompanion(KudosCompanion data) {
    return KudosRow(
      kudosId: data.kudosId.present ? data.kudosId.value : this.kudosId,
      fromProfileId: data.fromProfileId.present
          ? data.fromProfileId.value
          : this.fromProfileId,
      toProfileId:
          data.toProfileId.present ? data.toProfileId.value : this.toProfileId,
      message: data.message.present ? data.message.value : this.message,
      sentAt: data.sentAt.present ? data.sentAt.value : this.sentAt,
      seenAt: data.seenAt.present ? data.seenAt.value : this.seenAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KudosRow(')
          ..write('kudosId: $kudosId, ')
          ..write('fromProfileId: $fromProfileId, ')
          ..write('toProfileId: $toProfileId, ')
          ..write('message: $message, ')
          ..write('sentAt: $sentAt, ')
          ..write('seenAt: $seenAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(kudosId, fromProfileId, toProfileId, message, sentAt, seenAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KudosRow &&
          other.kudosId == this.kudosId &&
          other.fromProfileId == this.fromProfileId &&
          other.toProfileId == this.toProfileId &&
          other.message == this.message &&
          other.sentAt == this.sentAt &&
          other.seenAt == this.seenAt);
}

class KudosCompanion extends UpdateCompanion<KudosRow> {
  final Value<String> kudosId;
  final Value<String> fromProfileId;
  final Value<String> toProfileId;
  final Value<KudosMessage> message;
  final Value<int> sentAt;
  final Value<int?> seenAt;
  final Value<int> rowid;
  const KudosCompanion({
    this.kudosId = const Value.absent(),
    this.fromProfileId = const Value.absent(),
    this.toProfileId = const Value.absent(),
    this.message = const Value.absent(),
    this.sentAt = const Value.absent(),
    this.seenAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KudosCompanion.insert({
    required String kudosId,
    required String fromProfileId,
    required String toProfileId,
    required KudosMessage message,
    required int sentAt,
    this.seenAt = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : kudosId = Value(kudosId),
        fromProfileId = Value(fromProfileId),
        toProfileId = Value(toProfileId),
        message = Value(message),
        sentAt = Value(sentAt);
  static Insertable<KudosRow> custom({
    Expression<String>? kudosId,
    Expression<String>? fromProfileId,
    Expression<String>? toProfileId,
    Expression<String>? message,
    Expression<int>? sentAt,
    Expression<int>? seenAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kudosId != null) 'kudos_id': kudosId,
      if (fromProfileId != null) 'from_profile_id': fromProfileId,
      if (toProfileId != null) 'to_profile_id': toProfileId,
      if (message != null) 'message': message,
      if (sentAt != null) 'sent_at': sentAt,
      if (seenAt != null) 'seen_at': seenAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KudosCompanion copyWith(
      {Value<String>? kudosId,
      Value<String>? fromProfileId,
      Value<String>? toProfileId,
      Value<KudosMessage>? message,
      Value<int>? sentAt,
      Value<int?>? seenAt,
      Value<int>? rowid}) {
    return KudosCompanion(
      kudosId: kudosId ?? this.kudosId,
      fromProfileId: fromProfileId ?? this.fromProfileId,
      toProfileId: toProfileId ?? this.toProfileId,
      message: message ?? this.message,
      sentAt: sentAt ?? this.sentAt,
      seenAt: seenAt ?? this.seenAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kudosId.present) {
      map['kudos_id'] = Variable<String>(kudosId.value);
    }
    if (fromProfileId.present) {
      map['from_profile_id'] = Variable<String>(fromProfileId.value);
    }
    if (toProfileId.present) {
      map['to_profile_id'] = Variable<String>(toProfileId.value);
    }
    if (message.present) {
      map['message'] =
          Variable<String>($KudosTable.$convertermessage.toSql(message.value));
    }
    if (sentAt.present) {
      map['sent_at'] = Variable<int>(sentAt.value);
    }
    if (seenAt.present) {
      map['seen_at'] = Variable<int>(seenAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KudosCompanion(')
          ..write('kudosId: $kudosId, ')
          ..write('fromProfileId: $fromProfileId, ')
          ..write('toProfileId: $toProfileId, ')
          ..write('message: $message, ')
          ..write('sentAt: $sentAt, ')
          ..write('seenAt: $seenAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings
    with TableInfo<$AppSettingsTable, AppSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      check: () => id.equals(1),
      type: DriftSqlType.int,
      requiredDuringInsert: false);
  @override
  late final GeneratedColumnWithTypeConverter<UsageMode, String> usageMode =
      GeneratedColumn<String>('usage_mode', aliasedName, false,
              check: () => usageMode.isIn(UsageMode.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<UsageMode>($AppSettingsTable.$converterusageMode);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
      'created_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, usageMode, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSettingsRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSettingsRow(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      usageMode: $AppSettingsTable.$converterusageMode.fromSql(attachedDatabase
          .typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}usage_mode'])!),
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }

  static TypeConverter<UsageMode, String> $converterusageMode =
      UsageMode.converter;
}

class AppSettingsRow extends DataClass implements Insertable<AppSettingsRow> {
  final int id;
  final UsageMode usageMode;
  final int createdAt;
  const AppSettingsRow(
      {required this.id, required this.usageMode, required this.createdAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['usage_mode'] = Variable<String>(
          $AppSettingsTable.$converterusageMode.toSql(usageMode));
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      usageMode: Value(usageMode),
      createdAt: Value(createdAt),
    );
  }

  factory AppSettingsRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      usageMode: serializer.fromJson<UsageMode>(json['usageMode']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'usageMode': serializer.toJson<UsageMode>(usageMode),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  AppSettingsRow copyWith({int? id, UsageMode? usageMode, int? createdAt}) =>
      AppSettingsRow(
        id: id ?? this.id,
        usageMode: usageMode ?? this.usageMode,
        createdAt: createdAt ?? this.createdAt,
      );
  AppSettingsRow copyWithCompanion(AppSettingsCompanion data) {
    return AppSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      usageMode: data.usageMode.present ? data.usageMode.value : this.usageMode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsRow(')
          ..write('id: $id, ')
          ..write('usageMode: $usageMode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, usageMode, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSettingsRow &&
          other.id == this.id &&
          other.usageMode == this.usageMode &&
          other.createdAt == this.createdAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSettingsRow> {
  final Value<int> id;
  final Value<UsageMode> usageMode;
  final Value<int> createdAt;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.usageMode = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    required UsageMode usageMode,
    required int createdAt,
  })  : usageMode = Value(usageMode),
        createdAt = Value(createdAt);
  static Insertable<AppSettingsRow> custom({
    Expression<int>? id,
    Expression<String>? usageMode,
    Expression<int>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (usageMode != null) 'usage_mode': usageMode,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  AppSettingsCompanion copyWith(
      {Value<int>? id, Value<UsageMode>? usageMode, Value<int>? createdAt}) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      usageMode: usageMode ?? this.usageMode,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (usageMode.present) {
      map['usage_mode'] = Variable<String>(
          $AppSettingsTable.$converterusageMode.toSql(usageMode.value));
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('usageMode: $usageMode, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $ClassProgressImportsTable extends ClassProgressImports
    with TableInfo<$ClassProgressImportsTable, ClassProgressImportRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ClassProgressImportsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _importIdMeta =
      const VerificationMeta('importId');
  @override
  late final GeneratedColumn<String> importId = GeneratedColumn<String>(
      'import_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tutorProfileIdMeta =
      const VerificationMeta('tutorProfileId');
  @override
  late final GeneratedColumn<String> tutorProfileId = GeneratedColumn<String>(
      'tutor_profile_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES learner_profiles (profile_id) ON DELETE CASCADE'));
  static const VerificationMeta _learnerKeyMeta =
      const VerificationMeta('learnerKey');
  @override
  late final GeneratedColumn<String> learnerKey = GeneratedColumn<String>(
      'learner_key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _displayNameMeta =
      const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
      'display_name', aliasedName, false,
      check: () =>
          ComparableExpr(StringExpressionOperators(displayName).trim().length)
              .isBiggerThanValue(0),
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 30),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _avatarIdMeta =
      const VerificationMeta('avatarId');
  @override
  late final GeneratedColumn<String> avatarId = GeneratedColumn<String>(
      'avatar_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  late final GeneratedColumnWithTypeConverter<AgeBand, String> ageBand =
      GeneratedColumn<String>('age_band', aliasedName, false,
              check: () => ageBand.isIn(AgeBand.converter.codes),
              type: DriftSqlType.string,
              requiredDuringInsert: true)
          .withConverter<AgeBand>($ClassProgressImportsTable.$converterageBand);
  static const VerificationMeta _summaryJsonMeta =
      const VerificationMeta('summaryJson');
  @override
  late final GeneratedColumn<String> summaryJson = GeneratedColumn<String>(
      'summary_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _exportedAtMeta =
      const VerificationMeta('exportedAt');
  @override
  late final GeneratedColumn<int> exportedAt = GeneratedColumn<int>(
      'exported_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _importedAtMeta =
      const VerificationMeta('importedAt');
  @override
  late final GeneratedColumn<int> importedAt = GeneratedColumn<int>(
      'imported_at', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        importId,
        tutorProfileId,
        learnerKey,
        displayName,
        avatarId,
        ageBand,
        summaryJson,
        exportedAt,
        importedAt
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'class_progress_imports';
  @override
  VerificationContext validateIntegrity(
      Insertable<ClassProgressImportRow> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('import_id')) {
      context.handle(_importIdMeta,
          importId.isAcceptableOrUnknown(data['import_id']!, _importIdMeta));
    } else if (isInserting) {
      context.missing(_importIdMeta);
    }
    if (data.containsKey('tutor_profile_id')) {
      context.handle(
          _tutorProfileIdMeta,
          tutorProfileId.isAcceptableOrUnknown(
              data['tutor_profile_id']!, _tutorProfileIdMeta));
    } else if (isInserting) {
      context.missing(_tutorProfileIdMeta);
    }
    if (data.containsKey('learner_key')) {
      context.handle(
          _learnerKeyMeta,
          learnerKey.isAcceptableOrUnknown(
              data['learner_key']!, _learnerKeyMeta));
    } else if (isInserting) {
      context.missing(_learnerKeyMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
          _displayNameMeta,
          displayName.isAcceptableOrUnknown(
              data['display_name']!, _displayNameMeta));
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('avatar_id')) {
      context.handle(_avatarIdMeta,
          avatarId.isAcceptableOrUnknown(data['avatar_id']!, _avatarIdMeta));
    } else if (isInserting) {
      context.missing(_avatarIdMeta);
    }
    if (data.containsKey('summary_json')) {
      context.handle(
          _summaryJsonMeta,
          summaryJson.isAcceptableOrUnknown(
              data['summary_json']!, _summaryJsonMeta));
    } else if (isInserting) {
      context.missing(_summaryJsonMeta);
    }
    if (data.containsKey('exported_at')) {
      context.handle(
          _exportedAtMeta,
          exportedAt.isAcceptableOrUnknown(
              data['exported_at']!, _exportedAtMeta));
    } else if (isInserting) {
      context.missing(_exportedAtMeta);
    }
    if (data.containsKey('imported_at')) {
      context.handle(
          _importedAtMeta,
          importedAt.isAcceptableOrUnknown(
              data['imported_at']!, _importedAtMeta));
    } else if (isInserting) {
      context.missing(_importedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {importId};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
        {tutorProfileId, learnerKey},
      ];
  @override
  ClassProgressImportRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassProgressImportRow(
      importId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}import_id'])!,
      tutorProfileId: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}tutor_profile_id'])!,
      learnerKey: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}learner_key'])!,
      displayName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      avatarId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}avatar_id'])!,
      ageBand: $ClassProgressImportsTable.$converterageBand.fromSql(
          attachedDatabase.typeMapping
              .read(DriftSqlType.string, data['${effectivePrefix}age_band'])!),
      summaryJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}summary_json'])!,
      exportedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}exported_at'])!,
      importedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}imported_at'])!,
    );
  }

  @override
  $ClassProgressImportsTable createAlias(String alias) {
    return $ClassProgressImportsTable(attachedDatabase, alias);
  }

  static TypeConverter<AgeBand, String> $converterageBand = AgeBand.converter;
}

class ClassProgressImportRow extends DataClass
    implements Insertable<ClassProgressImportRow> {
  final String importId;
  final String tutorProfileId;

  /// Identifiant du profil sur l'appareil de l'élève (aucune autre donnée
  /// d'identification).
  final String learnerKey;
  final String displayName;
  final String avatarId;
  final AgeBand ageBand;

  /// Résumé validé : maîtrises, devoirs, série, erreurs fréquentes.
  final String summaryJson;
  final int exportedAt;
  final int importedAt;
  const ClassProgressImportRow(
      {required this.importId,
      required this.tutorProfileId,
      required this.learnerKey,
      required this.displayName,
      required this.avatarId,
      required this.ageBand,
      required this.summaryJson,
      required this.exportedAt,
      required this.importedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['import_id'] = Variable<String>(importId);
    map['tutor_profile_id'] = Variable<String>(tutorProfileId);
    map['learner_key'] = Variable<String>(learnerKey);
    map['display_name'] = Variable<String>(displayName);
    map['avatar_id'] = Variable<String>(avatarId);
    {
      map['age_band'] = Variable<String>(
          $ClassProgressImportsTable.$converterageBand.toSql(ageBand));
    }
    map['summary_json'] = Variable<String>(summaryJson);
    map['exported_at'] = Variable<int>(exportedAt);
    map['imported_at'] = Variable<int>(importedAt);
    return map;
  }

  ClassProgressImportsCompanion toCompanion(bool nullToAbsent) {
    return ClassProgressImportsCompanion(
      importId: Value(importId),
      tutorProfileId: Value(tutorProfileId),
      learnerKey: Value(learnerKey),
      displayName: Value(displayName),
      avatarId: Value(avatarId),
      ageBand: Value(ageBand),
      summaryJson: Value(summaryJson),
      exportedAt: Value(exportedAt),
      importedAt: Value(importedAt),
    );
  }

  factory ClassProgressImportRow.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassProgressImportRow(
      importId: serializer.fromJson<String>(json['importId']),
      tutorProfileId: serializer.fromJson<String>(json['tutorProfileId']),
      learnerKey: serializer.fromJson<String>(json['learnerKey']),
      displayName: serializer.fromJson<String>(json['displayName']),
      avatarId: serializer.fromJson<String>(json['avatarId']),
      ageBand: serializer.fromJson<AgeBand>(json['ageBand']),
      summaryJson: serializer.fromJson<String>(json['summaryJson']),
      exportedAt: serializer.fromJson<int>(json['exportedAt']),
      importedAt: serializer.fromJson<int>(json['importedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'importId': serializer.toJson<String>(importId),
      'tutorProfileId': serializer.toJson<String>(tutorProfileId),
      'learnerKey': serializer.toJson<String>(learnerKey),
      'displayName': serializer.toJson<String>(displayName),
      'avatarId': serializer.toJson<String>(avatarId),
      'ageBand': serializer.toJson<AgeBand>(ageBand),
      'summaryJson': serializer.toJson<String>(summaryJson),
      'exportedAt': serializer.toJson<int>(exportedAt),
      'importedAt': serializer.toJson<int>(importedAt),
    };
  }

  ClassProgressImportRow copyWith(
          {String? importId,
          String? tutorProfileId,
          String? learnerKey,
          String? displayName,
          String? avatarId,
          AgeBand? ageBand,
          String? summaryJson,
          int? exportedAt,
          int? importedAt}) =>
      ClassProgressImportRow(
        importId: importId ?? this.importId,
        tutorProfileId: tutorProfileId ?? this.tutorProfileId,
        learnerKey: learnerKey ?? this.learnerKey,
        displayName: displayName ?? this.displayName,
        avatarId: avatarId ?? this.avatarId,
        ageBand: ageBand ?? this.ageBand,
        summaryJson: summaryJson ?? this.summaryJson,
        exportedAt: exportedAt ?? this.exportedAt,
        importedAt: importedAt ?? this.importedAt,
      );
  ClassProgressImportRow copyWithCompanion(ClassProgressImportsCompanion data) {
    return ClassProgressImportRow(
      importId: data.importId.present ? data.importId.value : this.importId,
      tutorProfileId: data.tutorProfileId.present
          ? data.tutorProfileId.value
          : this.tutorProfileId,
      learnerKey:
          data.learnerKey.present ? data.learnerKey.value : this.learnerKey,
      displayName:
          data.displayName.present ? data.displayName.value : this.displayName,
      avatarId: data.avatarId.present ? data.avatarId.value : this.avatarId,
      ageBand: data.ageBand.present ? data.ageBand.value : this.ageBand,
      summaryJson:
          data.summaryJson.present ? data.summaryJson.value : this.summaryJson,
      exportedAt:
          data.exportedAt.present ? data.exportedAt.value : this.exportedAt,
      importedAt:
          data.importedAt.present ? data.importedAt.value : this.importedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassProgressImportRow(')
          ..write('importId: $importId, ')
          ..write('tutorProfileId: $tutorProfileId, ')
          ..write('learnerKey: $learnerKey, ')
          ..write('displayName: $displayName, ')
          ..write('avatarId: $avatarId, ')
          ..write('ageBand: $ageBand, ')
          ..write('summaryJson: $summaryJson, ')
          ..write('exportedAt: $exportedAt, ')
          ..write('importedAt: $importedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(importId, tutorProfileId, learnerKey,
      displayName, avatarId, ageBand, summaryJson, exportedAt, importedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassProgressImportRow &&
          other.importId == this.importId &&
          other.tutorProfileId == this.tutorProfileId &&
          other.learnerKey == this.learnerKey &&
          other.displayName == this.displayName &&
          other.avatarId == this.avatarId &&
          other.ageBand == this.ageBand &&
          other.summaryJson == this.summaryJson &&
          other.exportedAt == this.exportedAt &&
          other.importedAt == this.importedAt);
}

class ClassProgressImportsCompanion
    extends UpdateCompanion<ClassProgressImportRow> {
  final Value<String> importId;
  final Value<String> tutorProfileId;
  final Value<String> learnerKey;
  final Value<String> displayName;
  final Value<String> avatarId;
  final Value<AgeBand> ageBand;
  final Value<String> summaryJson;
  final Value<int> exportedAt;
  final Value<int> importedAt;
  final Value<int> rowid;
  const ClassProgressImportsCompanion({
    this.importId = const Value.absent(),
    this.tutorProfileId = const Value.absent(),
    this.learnerKey = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarId = const Value.absent(),
    this.ageBand = const Value.absent(),
    this.summaryJson = const Value.absent(),
    this.exportedAt = const Value.absent(),
    this.importedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClassProgressImportsCompanion.insert({
    required String importId,
    required String tutorProfileId,
    required String learnerKey,
    required String displayName,
    required String avatarId,
    required AgeBand ageBand,
    required String summaryJson,
    required int exportedAt,
    required int importedAt,
    this.rowid = const Value.absent(),
  })  : importId = Value(importId),
        tutorProfileId = Value(tutorProfileId),
        learnerKey = Value(learnerKey),
        displayName = Value(displayName),
        avatarId = Value(avatarId),
        ageBand = Value(ageBand),
        summaryJson = Value(summaryJson),
        exportedAt = Value(exportedAt),
        importedAt = Value(importedAt);
  static Insertable<ClassProgressImportRow> custom({
    Expression<String>? importId,
    Expression<String>? tutorProfileId,
    Expression<String>? learnerKey,
    Expression<String>? displayName,
    Expression<String>? avatarId,
    Expression<String>? ageBand,
    Expression<String>? summaryJson,
    Expression<int>? exportedAt,
    Expression<int>? importedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (importId != null) 'import_id': importId,
      if (tutorProfileId != null) 'tutor_profile_id': tutorProfileId,
      if (learnerKey != null) 'learner_key': learnerKey,
      if (displayName != null) 'display_name': displayName,
      if (avatarId != null) 'avatar_id': avatarId,
      if (ageBand != null) 'age_band': ageBand,
      if (summaryJson != null) 'summary_json': summaryJson,
      if (exportedAt != null) 'exported_at': exportedAt,
      if (importedAt != null) 'imported_at': importedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClassProgressImportsCompanion copyWith(
      {Value<String>? importId,
      Value<String>? tutorProfileId,
      Value<String>? learnerKey,
      Value<String>? displayName,
      Value<String>? avatarId,
      Value<AgeBand>? ageBand,
      Value<String>? summaryJson,
      Value<int>? exportedAt,
      Value<int>? importedAt,
      Value<int>? rowid}) {
    return ClassProgressImportsCompanion(
      importId: importId ?? this.importId,
      tutorProfileId: tutorProfileId ?? this.tutorProfileId,
      learnerKey: learnerKey ?? this.learnerKey,
      displayName: displayName ?? this.displayName,
      avatarId: avatarId ?? this.avatarId,
      ageBand: ageBand ?? this.ageBand,
      summaryJson: summaryJson ?? this.summaryJson,
      exportedAt: exportedAt ?? this.exportedAt,
      importedAt: importedAt ?? this.importedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (importId.present) {
      map['import_id'] = Variable<String>(importId.value);
    }
    if (tutorProfileId.present) {
      map['tutor_profile_id'] = Variable<String>(tutorProfileId.value);
    }
    if (learnerKey.present) {
      map['learner_key'] = Variable<String>(learnerKey.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarId.present) {
      map['avatar_id'] = Variable<String>(avatarId.value);
    }
    if (ageBand.present) {
      map['age_band'] = Variable<String>(
          $ClassProgressImportsTable.$converterageBand.toSql(ageBand.value));
    }
    if (summaryJson.present) {
      map['summary_json'] = Variable<String>(summaryJson.value);
    }
    if (exportedAt.present) {
      map['exported_at'] = Variable<int>(exportedAt.value);
    }
    if (importedAt.present) {
      map['imported_at'] = Variable<int>(importedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassProgressImportsCompanion(')
          ..write('importId: $importId, ')
          ..write('tutorProfileId: $tutorProfileId, ')
          ..write('learnerKey: $learnerKey, ')
          ..write('displayName: $displayName, ')
          ..write('avatarId: $avatarId, ')
          ..write('ageBand: $ageBand, ')
          ..write('summaryJson: $summaryJson, ')
          ..write('exportedAt: $exportedAt, ')
          ..write('importedAt: $importedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ParentSettingsTable parentSettings = $ParentSettingsTable(this);
  late final $LearnerProfilesTable learnerProfiles =
      $LearnerProfilesTable(this);
  late final $ConceptsTable concepts = $ConceptsTable(this);
  late final $TrackConceptsTable trackConcepts = $TrackConceptsTable(this);
  late final $ConceptDependenciesTable conceptDependencies =
      $ConceptDependenciesTable(this);
  late final $ItemsTable items = $ItemsTable(this);
  late final $ItemStepsTable itemSteps = $ItemStepsTable(this);
  late final $MisconceptionsTable misconceptions = $MisconceptionsTable(this);
  late final $GlossaryTermsTable glossaryTerms = $GlossaryTermsTable(this);
  late final $ReviewStatesTable reviewStates = $ReviewStatesTable(this);
  late final $PracticeTestRunsTable practiceTestRuns =
      $PracticeTestRunsTable(this);
  late final $AttemptEventsTable attemptEvents = $AttemptEventsTable(this);
  late final $ContentFeedbackTable contentFeedback =
      $ContentFeedbackTable(this);
  late final $ActiveSessionSnapshotsTable activeSessionSnapshots =
      $ActiveSessionSnapshotsTable(this);
  late final $KudosTable kudos = $KudosTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $ClassProgressImportsTable classProgressImports =
      $ClassProgressImportsTable(this);
  late final ConceptGraphDao conceptGraphDao =
      ConceptGraphDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        parentSettings,
        learnerProfiles,
        concepts,
        trackConcepts,
        conceptDependencies,
        items,
        itemSteps,
        misconceptions,
        glossaryTerms,
        reviewStates,
        practiceTestRuns,
        attemptEvents,
        contentFeedback,
        activeSessionSnapshots,
        kudos,
        appSettings,
        classProgressImports
      ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('concepts',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('track_concepts', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('concepts',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('concept_dependencies', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('concepts',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('concept_dependencies', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('concepts',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('items', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('item_steps', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('concepts',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('misconceptions', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('review_states', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('concepts',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('review_states', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('practice_test_runs', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('attempt_events', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('attempt_events', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('practice_test_runs',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('attempt_events', kind: UpdateKind.update),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('content_feedback', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('content_feedback', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('concepts',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('content_feedback', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('active_session_snapshots', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('items',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('active_session_snapshots', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('kudos', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('kudos', kind: UpdateKind.delete),
            ],
          ),
          WritePropagation(
            on: TableUpdateQuery.onTableName('learner_profiles',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('class_progress_imports', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$ParentSettingsTableCreateCompanionBuilder = ParentSettingsCompanion
    Function({
  Value<int> id,
  required String pinHash,
  required AppLocale parentLocale,
  required int createdAt,
  Value<int?> weeklyFamilyGoal,
});
typedef $$ParentSettingsTableUpdateCompanionBuilder = ParentSettingsCompanion
    Function({
  Value<int> id,
  Value<String> pinHash,
  Value<AppLocale> parentLocale,
  Value<int> createdAt,
  Value<int?> weeklyFamilyGoal,
});

class $$ParentSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $ParentSettingsTable> {
  $$ParentSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AppLocale, AppLocale, String>
      get parentLocale => $composableBuilder(
          column: $table.parentLocale,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weeklyFamilyGoal => $composableBuilder(
      column: $table.weeklyFamilyGoal,
      builder: (column) => ColumnFilters(column));
}

class $$ParentSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ParentSettingsTable> {
  $$ParentSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get pinHash => $composableBuilder(
      column: $table.pinHash, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get parentLocale => $composableBuilder(
      column: $table.parentLocale,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weeklyFamilyGoal => $composableBuilder(
      column: $table.weeklyFamilyGoal,
      builder: (column) => ColumnOrderings(column));
}

class $$ParentSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ParentSettingsTable> {
  $$ParentSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AppLocale, String> get parentLocale =>
      $composableBuilder(
          column: $table.parentLocale, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get weeklyFamilyGoal => $composableBuilder(
      column: $table.weeklyFamilyGoal, builder: (column) => column);
}

class $$ParentSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ParentSettingsTable,
    ParentSettingsRow,
    $$ParentSettingsTableFilterComposer,
    $$ParentSettingsTableOrderingComposer,
    $$ParentSettingsTableAnnotationComposer,
    $$ParentSettingsTableCreateCompanionBuilder,
    $$ParentSettingsTableUpdateCompanionBuilder,
    (
      ParentSettingsRow,
      BaseReferences<_$AppDatabase, $ParentSettingsTable, ParentSettingsRow>
    ),
    ParentSettingsRow,
    PrefetchHooks Function()> {
  $$ParentSettingsTableTableManager(
      _$AppDatabase db, $ParentSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ParentSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ParentSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ParentSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> pinHash = const Value.absent(),
            Value<AppLocale> parentLocale = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<int?> weeklyFamilyGoal = const Value.absent(),
          }) =>
              ParentSettingsCompanion(
            id: id,
            pinHash: pinHash,
            parentLocale: parentLocale,
            createdAt: createdAt,
            weeklyFamilyGoal: weeklyFamilyGoal,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String pinHash,
            required AppLocale parentLocale,
            required int createdAt,
            Value<int?> weeklyFamilyGoal = const Value.absent(),
          }) =>
              ParentSettingsCompanion.insert(
            id: id,
            pinHash: pinHash,
            parentLocale: parentLocale,
            createdAt: createdAt,
            weeklyFamilyGoal: weeklyFamilyGoal,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ParentSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ParentSettingsTable,
    ParentSettingsRow,
    $$ParentSettingsTableFilterComposer,
    $$ParentSettingsTableOrderingComposer,
    $$ParentSettingsTableAnnotationComposer,
    $$ParentSettingsTableCreateCompanionBuilder,
    $$ParentSettingsTableUpdateCompanionBuilder,
    (
      ParentSettingsRow,
      BaseReferences<_$AppDatabase, $ParentSettingsTable, ParentSettingsRow>
    ),
    ParentSettingsRow,
    PrefetchHooks Function()>;
typedef $$LearnerProfilesTableCreateCompanionBuilder = LearnerProfilesCompanion
    Function({
  required String profileId,
  required String displayName,
  required String avatarId,
  required AgeBand ageBand,
  required LearnerRole role,
  required AppLocale learningLocale,
  required DecimalSeparator decimalSeparator,
  Value<String> interestsJson,
  Value<String?> goalsText,
  Value<int> dailyLimitMinutes,
  Value<bool> ttsEnabled,
  Value<String> tutoredProfileIdsJson,
  required int createdAt,
  Value<String> assignedConceptIdsJson,
  Value<int?> weeklyClassGoal,
  Value<LearningTrack> learningTrack,
  Value<int> rowid,
});
typedef $$LearnerProfilesTableUpdateCompanionBuilder = LearnerProfilesCompanion
    Function({
  Value<String> profileId,
  Value<String> displayName,
  Value<String> avatarId,
  Value<AgeBand> ageBand,
  Value<LearnerRole> role,
  Value<AppLocale> learningLocale,
  Value<DecimalSeparator> decimalSeparator,
  Value<String> interestsJson,
  Value<String?> goalsText,
  Value<int> dailyLimitMinutes,
  Value<bool> ttsEnabled,
  Value<String> tutoredProfileIdsJson,
  Value<int> createdAt,
  Value<String> assignedConceptIdsJson,
  Value<int?> weeklyClassGoal,
  Value<LearningTrack> learningTrack,
  Value<int> rowid,
});

final class $$LearnerProfilesTableReferences extends BaseReferences<
    _$AppDatabase, $LearnerProfilesTable, LearnerProfileRow> {
  $$LearnerProfilesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ReviewStatesTable, List<ReviewStateRow>>
      _reviewStatesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.reviewStates,
              aliasName: $_aliasNameGenerator(
                  db.learnerProfiles.profileId, db.reviewStates.profileId));

  $$ReviewStatesTableProcessedTableManager get reviewStatesRefs {
    final manager = $$ReviewStatesTableTableManager($_db, $_db.reviewStates)
        .filter((f) => f.profileId.profileId
            .sqlEquals($_itemColumn<String>('profile_id')!));

    final cache = $_typedResult.readTableOrNull(_reviewStatesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PracticeTestRunsTable, List<PracticeTestRunRow>>
      _practiceTestRunsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.practiceTestRuns,
              aliasName: $_aliasNameGenerator(
                  db.learnerProfiles.profileId, db.practiceTestRuns.profileId));

  $$PracticeTestRunsTableProcessedTableManager get practiceTestRunsRefs {
    final manager =
        $$PracticeTestRunsTableTableManager($_db, $_db.practiceTestRuns).filter(
            (f) => f.profileId.profileId
                .sqlEquals($_itemColumn<String>('profile_id')!));

    final cache =
        $_typedResult.readTableOrNull(_practiceTestRunsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AttemptEventsTable, List<AttemptEventRow>>
      _attemptEventsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attemptEvents,
              aliasName: $_aliasNameGenerator(
                  db.learnerProfiles.profileId, db.attemptEvents.profileId));

  $$AttemptEventsTableProcessedTableManager get attemptEventsRefs {
    final manager = $$AttemptEventsTableTableManager($_db, $_db.attemptEvents)
        .filter((f) => f.profileId.profileId
            .sqlEquals($_itemColumn<String>('profile_id')!));

    final cache = $_typedResult.readTableOrNull(_attemptEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ContentFeedbackTable, List<ContentFeedbackRow>>
      _contentFeedbackRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.contentFeedback,
              aliasName: $_aliasNameGenerator(
                  db.learnerProfiles.profileId, db.contentFeedback.profileId));

  $$ContentFeedbackTableProcessedTableManager get contentFeedbackRefs {
    final manager =
        $$ContentFeedbackTableTableManager($_db, $_db.contentFeedback).filter(
            (f) => f.profileId.profileId
                .sqlEquals($_itemColumn<String>('profile_id')!));

    final cache =
        $_typedResult.readTableOrNull(_contentFeedbackRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ActiveSessionSnapshotsTable,
      List<ActiveSessionSnapshotRow>> _activeSessionSnapshotsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.activeSessionSnapshots,
          aliasName: $_aliasNameGenerator(db.learnerProfiles.profileId,
              db.activeSessionSnapshots.profileId));

  $$ActiveSessionSnapshotsTableProcessedTableManager
      get activeSessionSnapshotsRefs {
    final manager = $$ActiveSessionSnapshotsTableTableManager(
            $_db, $_db.activeSessionSnapshots)
        .filter((f) => f.profileId.profileId
            .sqlEquals($_itemColumn<String>('profile_id')!));

    final cache =
        $_typedResult.readTableOrNull(_activeSessionSnapshotsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ClassProgressImportsTable,
      List<ClassProgressImportRow>> _classProgressImportsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.classProgressImports,
          aliasName: $_aliasNameGenerator(db.learnerProfiles.profileId,
              db.classProgressImports.tutorProfileId));

  $$ClassProgressImportsTableProcessedTableManager
      get classProgressImportsRefs {
    final manager =
        $$ClassProgressImportsTableTableManager($_db, $_db.classProgressImports)
            .filter((f) => f.tutorProfileId.profileId
                .sqlEquals($_itemColumn<String>('profile_id')!));

    final cache =
        $_typedResult.readTableOrNull(_classProgressImportsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LearnerProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTable> {
  $$LearnerProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarId => $composableBuilder(
      column: $table.avatarId, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AgeBand, AgeBand, String> get ageBand =>
      $composableBuilder(
          column: $table.ageBand,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<LearnerRole, LearnerRole, String> get role =>
      $composableBuilder(
          column: $table.role,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<AppLocale, AppLocale, String>
      get learningLocale => $composableBuilder(
          column: $table.learningLocale,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<DecimalSeparator, DecimalSeparator, String>
      get decimalSeparator => $composableBuilder(
          column: $table.decimalSeparator,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get interestsJson => $composableBuilder(
      column: $table.interestsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get goalsText => $composableBuilder(
      column: $table.goalsText, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get dailyLimitMinutes => $composableBuilder(
      column: $table.dailyLimitMinutes,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get ttsEnabled => $composableBuilder(
      column: $table.ttsEnabled, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tutoredProfileIdsJson => $composableBuilder(
      column: $table.tutoredProfileIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get assignedConceptIdsJson => $composableBuilder(
      column: $table.assignedConceptIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weeklyClassGoal => $composableBuilder(
      column: $table.weeklyClassGoal,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<LearningTrack, LearningTrack, String>
      get learningTrack => $composableBuilder(
          column: $table.learningTrack,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  Expression<bool> reviewStatesRefs(
      Expression<bool> Function($$ReviewStatesTableFilterComposer f) f) {
    final $$ReviewStatesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.reviewStates,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReviewStatesTableFilterComposer(
              $db: $db,
              $table: $db.reviewStates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> practiceTestRunsRefs(
      Expression<bool> Function($$PracticeTestRunsTableFilterComposer f) f) {
    final $$PracticeTestRunsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.practiceTestRuns,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTestRunsTableFilterComposer(
              $db: $db,
              $table: $db.practiceTestRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> attemptEventsRefs(
      Expression<bool> Function($$AttemptEventsTableFilterComposer f) f) {
    final $$AttemptEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.attemptEvents,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptEventsTableFilterComposer(
              $db: $db,
              $table: $db.attemptEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> contentFeedbackRefs(
      Expression<bool> Function($$ContentFeedbackTableFilterComposer f) f) {
    final $$ContentFeedbackTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.contentFeedback,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ContentFeedbackTableFilterComposer(
              $db: $db,
              $table: $db.contentFeedback,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> activeSessionSnapshotsRefs(
      Expression<bool> Function($$ActiveSessionSnapshotsTableFilterComposer f)
          f) {
    final $$ActiveSessionSnapshotsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.profileId,
            referencedTable: $db.activeSessionSnapshots,
            getReferencedColumn: (t) => t.profileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ActiveSessionSnapshotsTableFilterComposer(
                  $db: $db,
                  $table: $db.activeSessionSnapshots,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<bool> classProgressImportsRefs(
      Expression<bool> Function($$ClassProgressImportsTableFilterComposer f)
          f) {
    final $$ClassProgressImportsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.classProgressImports,
        getReferencedColumn: (t) => t.tutorProfileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ClassProgressImportsTableFilterComposer(
              $db: $db,
              $table: $db.classProgressImports,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LearnerProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTable> {
  $$LearnerProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get profileId => $composableBuilder(
      column: $table.profileId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarId => $composableBuilder(
      column: $table.avatarId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ageBand => $composableBuilder(
      column: $table.ageBand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role => $composableBuilder(
      column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get learningLocale => $composableBuilder(
      column: $table.learningLocale,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get decimalSeparator => $composableBuilder(
      column: $table.decimalSeparator,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get interestsJson => $composableBuilder(
      column: $table.interestsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get goalsText => $composableBuilder(
      column: $table.goalsText, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get dailyLimitMinutes => $composableBuilder(
      column: $table.dailyLimitMinutes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get ttsEnabled => $composableBuilder(
      column: $table.ttsEnabled, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tutoredProfileIdsJson => $composableBuilder(
      column: $table.tutoredProfileIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get assignedConceptIdsJson => $composableBuilder(
      column: $table.assignedConceptIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weeklyClassGoal => $composableBuilder(
      column: $table.weeklyClassGoal,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get learningTrack => $composableBuilder(
      column: $table.learningTrack,
      builder: (column) => ColumnOrderings(column));
}

class $$LearnerProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTable> {
  $$LearnerProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get profileId =>
      $composableBuilder(column: $table.profileId, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get avatarId =>
      $composableBuilder(column: $table.avatarId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AgeBand, String> get ageBand =>
      $composableBuilder(column: $table.ageBand, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LearnerRole, String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AppLocale, String> get learningLocale =>
      $composableBuilder(
          column: $table.learningLocale, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DecimalSeparator, String>
      get decimalSeparator => $composableBuilder(
          column: $table.decimalSeparator, builder: (column) => column);

  GeneratedColumn<String> get interestsJson => $composableBuilder(
      column: $table.interestsJson, builder: (column) => column);

  GeneratedColumn<String> get goalsText =>
      $composableBuilder(column: $table.goalsText, builder: (column) => column);

  GeneratedColumn<int> get dailyLimitMinutes => $composableBuilder(
      column: $table.dailyLimitMinutes, builder: (column) => column);

  GeneratedColumn<bool> get ttsEnabled => $composableBuilder(
      column: $table.ttsEnabled, builder: (column) => column);

  GeneratedColumn<String> get tutoredProfileIdsJson => $composableBuilder(
      column: $table.tutoredProfileIdsJson, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get assignedConceptIdsJson => $composableBuilder(
      column: $table.assignedConceptIdsJson, builder: (column) => column);

  GeneratedColumn<int> get weeklyClassGoal => $composableBuilder(
      column: $table.weeklyClassGoal, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LearningTrack, String> get learningTrack =>
      $composableBuilder(
          column: $table.learningTrack, builder: (column) => column);

  Expression<T> reviewStatesRefs<T extends Object>(
      Expression<T> Function($$ReviewStatesTableAnnotationComposer a) f) {
    final $$ReviewStatesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.reviewStates,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReviewStatesTableAnnotationComposer(
              $db: $db,
              $table: $db.reviewStates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> practiceTestRunsRefs<T extends Object>(
      Expression<T> Function($$PracticeTestRunsTableAnnotationComposer a) f) {
    final $$PracticeTestRunsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.practiceTestRuns,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTestRunsTableAnnotationComposer(
              $db: $db,
              $table: $db.practiceTestRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> attemptEventsRefs<T extends Object>(
      Expression<T> Function($$AttemptEventsTableAnnotationComposer a) f) {
    final $$AttemptEventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.attemptEvents,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptEventsTableAnnotationComposer(
              $db: $db,
              $table: $db.attemptEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> contentFeedbackRefs<T extends Object>(
      Expression<T> Function($$ContentFeedbackTableAnnotationComposer a) f) {
    final $$ContentFeedbackTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.contentFeedback,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ContentFeedbackTableAnnotationComposer(
              $db: $db,
              $table: $db.contentFeedback,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> activeSessionSnapshotsRefs<T extends Object>(
      Expression<T> Function($$ActiveSessionSnapshotsTableAnnotationComposer a)
          f) {
    final $$ActiveSessionSnapshotsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.profileId,
            referencedTable: $db.activeSessionSnapshots,
            getReferencedColumn: (t) => t.profileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ActiveSessionSnapshotsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.activeSessionSnapshots,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> classProgressImportsRefs<T extends Object>(
      Expression<T> Function($$ClassProgressImportsTableAnnotationComposer a)
          f) {
    final $$ClassProgressImportsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.profileId,
            referencedTable: $db.classProgressImports,
            getReferencedColumn: (t) => t.tutorProfileId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ClassProgressImportsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.classProgressImports,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$LearnerProfilesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LearnerProfilesTable,
    LearnerProfileRow,
    $$LearnerProfilesTableFilterComposer,
    $$LearnerProfilesTableOrderingComposer,
    $$LearnerProfilesTableAnnotationComposer,
    $$LearnerProfilesTableCreateCompanionBuilder,
    $$LearnerProfilesTableUpdateCompanionBuilder,
    (LearnerProfileRow, $$LearnerProfilesTableReferences),
    LearnerProfileRow,
    PrefetchHooks Function(
        {bool reviewStatesRefs,
        bool practiceTestRunsRefs,
        bool attemptEventsRefs,
        bool contentFeedbackRefs,
        bool activeSessionSnapshotsRefs,
        bool classProgressImportsRefs})> {
  $$LearnerProfilesTableTableManager(
      _$AppDatabase db, $LearnerProfilesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LearnerProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LearnerProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LearnerProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> avatarId = const Value.absent(),
            Value<AgeBand> ageBand = const Value.absent(),
            Value<LearnerRole> role = const Value.absent(),
            Value<AppLocale> learningLocale = const Value.absent(),
            Value<DecimalSeparator> decimalSeparator = const Value.absent(),
            Value<String> interestsJson = const Value.absent(),
            Value<String?> goalsText = const Value.absent(),
            Value<int> dailyLimitMinutes = const Value.absent(),
            Value<bool> ttsEnabled = const Value.absent(),
            Value<String> tutoredProfileIdsJson = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
            Value<String> assignedConceptIdsJson = const Value.absent(),
            Value<int?> weeklyClassGoal = const Value.absent(),
            Value<LearningTrack> learningTrack = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LearnerProfilesCompanion(
            profileId: profileId,
            displayName: displayName,
            avatarId: avatarId,
            ageBand: ageBand,
            role: role,
            learningLocale: learningLocale,
            decimalSeparator: decimalSeparator,
            interestsJson: interestsJson,
            goalsText: goalsText,
            dailyLimitMinutes: dailyLimitMinutes,
            ttsEnabled: ttsEnabled,
            tutoredProfileIdsJson: tutoredProfileIdsJson,
            createdAt: createdAt,
            assignedConceptIdsJson: assignedConceptIdsJson,
            weeklyClassGoal: weeklyClassGoal,
            learningTrack: learningTrack,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String displayName,
            required String avatarId,
            required AgeBand ageBand,
            required LearnerRole role,
            required AppLocale learningLocale,
            required DecimalSeparator decimalSeparator,
            Value<String> interestsJson = const Value.absent(),
            Value<String?> goalsText = const Value.absent(),
            Value<int> dailyLimitMinutes = const Value.absent(),
            Value<bool> ttsEnabled = const Value.absent(),
            Value<String> tutoredProfileIdsJson = const Value.absent(),
            required int createdAt,
            Value<String> assignedConceptIdsJson = const Value.absent(),
            Value<int?> weeklyClassGoal = const Value.absent(),
            Value<LearningTrack> learningTrack = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LearnerProfilesCompanion.insert(
            profileId: profileId,
            displayName: displayName,
            avatarId: avatarId,
            ageBand: ageBand,
            role: role,
            learningLocale: learningLocale,
            decimalSeparator: decimalSeparator,
            interestsJson: interestsJson,
            goalsText: goalsText,
            dailyLimitMinutes: dailyLimitMinutes,
            ttsEnabled: ttsEnabled,
            tutoredProfileIdsJson: tutoredProfileIdsJson,
            createdAt: createdAt,
            assignedConceptIdsJson: assignedConceptIdsJson,
            weeklyClassGoal: weeklyClassGoal,
            learningTrack: learningTrack,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LearnerProfilesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {reviewStatesRefs = false,
              practiceTestRunsRefs = false,
              attemptEventsRefs = false,
              contentFeedbackRefs = false,
              activeSessionSnapshotsRefs = false,
              classProgressImportsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (reviewStatesRefs) db.reviewStates,
                if (practiceTestRunsRefs) db.practiceTestRuns,
                if (attemptEventsRefs) db.attemptEvents,
                if (contentFeedbackRefs) db.contentFeedback,
                if (activeSessionSnapshotsRefs) db.activeSessionSnapshots,
                if (classProgressImportsRefs) db.classProgressImports
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (reviewStatesRefs)
                    await $_getPrefetchedData<LearnerProfileRow,
                            $LearnerProfilesTable, ReviewStateRow>(
                        currentTable: table,
                        referencedTable: $$LearnerProfilesTableReferences
                            ._reviewStatesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LearnerProfilesTableReferences(db, table, p0)
                                .reviewStatesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.profileId),
                        typedResults: items),
                  if (practiceTestRunsRefs)
                    await $_getPrefetchedData<LearnerProfileRow,
                            $LearnerProfilesTable, PracticeTestRunRow>(
                        currentTable: table,
                        referencedTable: $$LearnerProfilesTableReferences
                            ._practiceTestRunsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LearnerProfilesTableReferences(db, table, p0)
                                .practiceTestRunsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.profileId),
                        typedResults: items),
                  if (attemptEventsRefs)
                    await $_getPrefetchedData<LearnerProfileRow,
                            $LearnerProfilesTable, AttemptEventRow>(
                        currentTable: table,
                        referencedTable: $$LearnerProfilesTableReferences
                            ._attemptEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LearnerProfilesTableReferences(db, table, p0)
                                .attemptEventsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.profileId),
                        typedResults: items),
                  if (contentFeedbackRefs)
                    await $_getPrefetchedData<LearnerProfileRow,
                            $LearnerProfilesTable, ContentFeedbackRow>(
                        currentTable: table,
                        referencedTable: $$LearnerProfilesTableReferences
                            ._contentFeedbackRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LearnerProfilesTableReferences(db, table, p0)
                                .contentFeedbackRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.profileId),
                        typedResults: items),
                  if (activeSessionSnapshotsRefs)
                    await $_getPrefetchedData<LearnerProfileRow,
                            $LearnerProfilesTable, ActiveSessionSnapshotRow>(
                        currentTable: table,
                        referencedTable: $$LearnerProfilesTableReferences
                            ._activeSessionSnapshotsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LearnerProfilesTableReferences(db, table, p0)
                                .activeSessionSnapshotsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.profileId == item.profileId),
                        typedResults: items),
                  if (classProgressImportsRefs)
                    await $_getPrefetchedData<LearnerProfileRow,
                            $LearnerProfilesTable, ClassProgressImportRow>(
                        currentTable: table,
                        referencedTable: $$LearnerProfilesTableReferences
                            ._classProgressImportsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LearnerProfilesTableReferences(db, table, p0)
                                .classProgressImportsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems.where(
                                (e) => e.tutorProfileId == item.profileId),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LearnerProfilesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LearnerProfilesTable,
    LearnerProfileRow,
    $$LearnerProfilesTableFilterComposer,
    $$LearnerProfilesTableOrderingComposer,
    $$LearnerProfilesTableAnnotationComposer,
    $$LearnerProfilesTableCreateCompanionBuilder,
    $$LearnerProfilesTableUpdateCompanionBuilder,
    (LearnerProfileRow, $$LearnerProfilesTableReferences),
    LearnerProfileRow,
    PrefetchHooks Function(
        {bool reviewStatesRefs,
        bool practiceTestRunsRefs,
        bool attemptEventsRefs,
        bool contentFeedbackRefs,
        bool activeSessionSnapshotsRefs,
        bool classProgressImportsRefs})>;
typedef $$ConceptsTableCreateCompanionBuilder = ConceptsCompanion Function({
  required String conceptId,
  required int sequenceOrder,
  required String gradeBand,
  required String nameI18nJson,
  Value<String?> keyIdeaI18nJson,
  Value<String?> workedExampleI18nJson,
  Value<String?> commonPitfallI18nJson,
  Value<ReviewStatus> lessonReviewStatus,
  Value<LearningTrack?> exclusiveTrack,
  Value<int> rowid,
});
typedef $$ConceptsTableUpdateCompanionBuilder = ConceptsCompanion Function({
  Value<String> conceptId,
  Value<int> sequenceOrder,
  Value<String> gradeBand,
  Value<String> nameI18nJson,
  Value<String?> keyIdeaI18nJson,
  Value<String?> workedExampleI18nJson,
  Value<String?> commonPitfallI18nJson,
  Value<ReviewStatus> lessonReviewStatus,
  Value<LearningTrack?> exclusiveTrack,
  Value<int> rowid,
});

final class $$ConceptsTableReferences
    extends BaseReferences<_$AppDatabase, $ConceptsTable, ConceptRow> {
  $$ConceptsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TrackConceptsTable, List<TrackConceptRow>>
      _trackConceptsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.trackConcepts,
              aliasName: $_aliasNameGenerator(
                  db.concepts.conceptId, db.trackConcepts.conceptId));

  $$TrackConceptsTableProcessedTableManager get trackConceptsRefs {
    final manager = $$TrackConceptsTableTableManager($_db, $_db.trackConcepts)
        .filter((f) => f.conceptId.conceptId
            .sqlEquals($_itemColumn<String>('concept_id')!));

    final cache = $_typedResult.readTableOrNull(_trackConceptsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ConceptDependenciesTable,
      List<ConceptDependencyRow>> _dependentLinksTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.conceptDependencies,
          aliasName: $_aliasNameGenerator(
              db.concepts.conceptId, db.conceptDependencies.conceptId));

  $$ConceptDependenciesTableProcessedTableManager get dependentLinks {
    final manager =
        $$ConceptDependenciesTableTableManager($_db, $_db.conceptDependencies)
            .filter((f) => f.conceptId.conceptId
                .sqlEquals($_itemColumn<String>('concept_id')!));

    final cache = $_typedResult.readTableOrNull(_dependentLinksTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ConceptDependenciesTable,
      List<ConceptDependencyRow>> _prerequisiteLinksTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.conceptDependencies,
          aliasName: $_aliasNameGenerator(db.concepts.conceptId,
              db.conceptDependencies.prerequisiteConceptId));

  $$ConceptDependenciesTableProcessedTableManager get prerequisiteLinks {
    final manager =
        $$ConceptDependenciesTableTableManager($_db, $_db.conceptDependencies)
            .filter((f) => f.prerequisiteConceptId.conceptId
                .sqlEquals($_itemColumn<String>('concept_id')!));

    final cache = $_typedResult.readTableOrNull(_prerequisiteLinksTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ItemsTable, List<ItemRow>> _itemsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.items,
          aliasName:
              $_aliasNameGenerator(db.concepts.conceptId, db.items.conceptId));

  $$ItemsTableProcessedTableManager get itemsRefs {
    final manager = $$ItemsTableTableManager($_db, $_db.items).filter((f) =>
        f.conceptId.conceptId.sqlEquals($_itemColumn<String>('concept_id')!));

    final cache = $_typedResult.readTableOrNull(_itemsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$MisconceptionsTable, List<MisconceptionRow>>
      _misconceptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.misconceptions,
              aliasName: $_aliasNameGenerator(db.concepts.conceptId,
                  db.misconceptions.remediationConceptId));

  $$MisconceptionsTableProcessedTableManager get misconceptionsRefs {
    final manager = $$MisconceptionsTableTableManager($_db, $_db.misconceptions)
        .filter((f) => f.remediationConceptId.conceptId
            .sqlEquals($_itemColumn<String>('concept_id')!));

    final cache = $_typedResult.readTableOrNull(_misconceptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ReviewStatesTable, List<ReviewStateRow>>
      _reviewStatesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.reviewStates,
              aliasName: $_aliasNameGenerator(
                  db.concepts.conceptId, db.reviewStates.conceptId));

  $$ReviewStatesTableProcessedTableManager get reviewStatesRefs {
    final manager = $$ReviewStatesTableTableManager($_db, $_db.reviewStates)
        .filter((f) => f.conceptId.conceptId
            .sqlEquals($_itemColumn<String>('concept_id')!));

    final cache = $_typedResult.readTableOrNull(_reviewStatesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ContentFeedbackTable, List<ContentFeedbackRow>>
      _contentFeedbackRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.contentFeedback,
              aliasName: $_aliasNameGenerator(
                  db.concepts.conceptId, db.contentFeedback.conceptId));

  $$ContentFeedbackTableProcessedTableManager get contentFeedbackRefs {
    final manager =
        $$ContentFeedbackTableTableManager($_db, $_db.contentFeedback).filter(
            (f) => f.conceptId.conceptId
                .sqlEquals($_itemColumn<String>('concept_id')!));

    final cache =
        $_typedResult.readTableOrNull(_contentFeedbackRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ConceptsTableFilterComposer
    extends Composer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get conceptId => $composableBuilder(
      column: $table.conceptId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sequenceOrder => $composableBuilder(
      column: $table.sequenceOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gradeBand => $composableBuilder(
      column: $table.gradeBand, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get nameI18nJson => $composableBuilder(
      column: $table.nameI18nJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get keyIdeaI18nJson => $composableBuilder(
      column: $table.keyIdeaI18nJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workedExampleI18nJson => $composableBuilder(
      column: $table.workedExampleI18nJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get commonPitfallI18nJson => $composableBuilder(
      column: $table.commonPitfallI18nJson,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ReviewStatus, ReviewStatus, String>
      get lessonReviewStatus => $composableBuilder(
          column: $table.lessonReviewStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<LearningTrack?, LearningTrack, String>
      get exclusiveTrack => $composableBuilder(
          column: $table.exclusiveTrack,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  Expression<bool> trackConceptsRefs(
      Expression<bool> Function($$TrackConceptsTableFilterComposer f) f) {
    final $$TrackConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.trackConcepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TrackConceptsTableFilterComposer(
              $db: $db,
              $table: $db.trackConcepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> dependentLinks(
      Expression<bool> Function($$ConceptDependenciesTableFilterComposer f) f) {
    final $$ConceptDependenciesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.conceptDependencies,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptDependenciesTableFilterComposer(
              $db: $db,
              $table: $db.conceptDependencies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> prerequisiteLinks(
      Expression<bool> Function($$ConceptDependenciesTableFilterComposer f) f) {
    final $$ConceptDependenciesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.conceptDependencies,
        getReferencedColumn: (t) => t.prerequisiteConceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptDependenciesTableFilterComposer(
              $db: $db,
              $table: $db.conceptDependencies,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> itemsRefs(
      Expression<bool> Function($$ItemsTableFilterComposer f) f) {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableFilterComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> misconceptionsRefs(
      Expression<bool> Function($$MisconceptionsTableFilterComposer f) f) {
    final $$MisconceptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.misconceptions,
        getReferencedColumn: (t) => t.remediationConceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MisconceptionsTableFilterComposer(
              $db: $db,
              $table: $db.misconceptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> reviewStatesRefs(
      Expression<bool> Function($$ReviewStatesTableFilterComposer f) f) {
    final $$ReviewStatesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.reviewStates,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReviewStatesTableFilterComposer(
              $db: $db,
              $table: $db.reviewStates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> contentFeedbackRefs(
      Expression<bool> Function($$ContentFeedbackTableFilterComposer f) f) {
    final $$ContentFeedbackTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.contentFeedback,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ContentFeedbackTableFilterComposer(
              $db: $db,
              $table: $db.contentFeedback,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ConceptsTableOrderingComposer
    extends Composer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get conceptId => $composableBuilder(
      column: $table.conceptId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sequenceOrder => $composableBuilder(
      column: $table.sequenceOrder,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gradeBand => $composableBuilder(
      column: $table.gradeBand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get nameI18nJson => $composableBuilder(
      column: $table.nameI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get keyIdeaI18nJson => $composableBuilder(
      column: $table.keyIdeaI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workedExampleI18nJson => $composableBuilder(
      column: $table.workedExampleI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get commonPitfallI18nJson => $composableBuilder(
      column: $table.commonPitfallI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get lessonReviewStatus => $composableBuilder(
      column: $table.lessonReviewStatus,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get exclusiveTrack => $composableBuilder(
      column: $table.exclusiveTrack,
      builder: (column) => ColumnOrderings(column));
}

class $$ConceptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConceptsTable> {
  $$ConceptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get conceptId =>
      $composableBuilder(column: $table.conceptId, builder: (column) => column);

  GeneratedColumn<int> get sequenceOrder => $composableBuilder(
      column: $table.sequenceOrder, builder: (column) => column);

  GeneratedColumn<String> get gradeBand =>
      $composableBuilder(column: $table.gradeBand, builder: (column) => column);

  GeneratedColumn<String> get nameI18nJson => $composableBuilder(
      column: $table.nameI18nJson, builder: (column) => column);

  GeneratedColumn<String> get keyIdeaI18nJson => $composableBuilder(
      column: $table.keyIdeaI18nJson, builder: (column) => column);

  GeneratedColumn<String> get workedExampleI18nJson => $composableBuilder(
      column: $table.workedExampleI18nJson, builder: (column) => column);

  GeneratedColumn<String> get commonPitfallI18nJson => $composableBuilder(
      column: $table.commonPitfallI18nJson, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ReviewStatus, String>
      get lessonReviewStatus => $composableBuilder(
          column: $table.lessonReviewStatus, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LearningTrack?, String> get exclusiveTrack =>
      $composableBuilder(
          column: $table.exclusiveTrack, builder: (column) => column);

  Expression<T> trackConceptsRefs<T extends Object>(
      Expression<T> Function($$TrackConceptsTableAnnotationComposer a) f) {
    final $$TrackConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.trackConcepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$TrackConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.trackConcepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> dependentLinks<T extends Object>(
      Expression<T> Function($$ConceptDependenciesTableAnnotationComposer a)
          f) {
    final $$ConceptDependenciesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.conceptId,
            referencedTable: $db.conceptDependencies,
            getReferencedColumn: (t) => t.conceptId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ConceptDependenciesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.conceptDependencies,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> prerequisiteLinks<T extends Object>(
      Expression<T> Function($$ConceptDependenciesTableAnnotationComposer a)
          f) {
    final $$ConceptDependenciesTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.conceptId,
            referencedTable: $db.conceptDependencies,
            getReferencedColumn: (t) => t.prerequisiteConceptId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ConceptDependenciesTableAnnotationComposer(
                  $db: $db,
                  $table: $db.conceptDependencies,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> itemsRefs<T extends Object>(
      Expression<T> Function($$ItemsTableAnnotationComposer a) f) {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> misconceptionsRefs<T extends Object>(
      Expression<T> Function($$MisconceptionsTableAnnotationComposer a) f) {
    final $$MisconceptionsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.misconceptions,
        getReferencedColumn: (t) => t.remediationConceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$MisconceptionsTableAnnotationComposer(
              $db: $db,
              $table: $db.misconceptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> reviewStatesRefs<T extends Object>(
      Expression<T> Function($$ReviewStatesTableAnnotationComposer a) f) {
    final $$ReviewStatesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.reviewStates,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ReviewStatesTableAnnotationComposer(
              $db: $db,
              $table: $db.reviewStates,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> contentFeedbackRefs<T extends Object>(
      Expression<T> Function($$ContentFeedbackTableAnnotationComposer a) f) {
    final $$ContentFeedbackTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.contentFeedback,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ContentFeedbackTableAnnotationComposer(
              $db: $db,
              $table: $db.contentFeedback,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$ConceptsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ConceptsTable,
    ConceptRow,
    $$ConceptsTableFilterComposer,
    $$ConceptsTableOrderingComposer,
    $$ConceptsTableAnnotationComposer,
    $$ConceptsTableCreateCompanionBuilder,
    $$ConceptsTableUpdateCompanionBuilder,
    (ConceptRow, $$ConceptsTableReferences),
    ConceptRow,
    PrefetchHooks Function(
        {bool trackConceptsRefs,
        bool dependentLinks,
        bool prerequisiteLinks,
        bool itemsRefs,
        bool misconceptionsRefs,
        bool reviewStatesRefs,
        bool contentFeedbackRefs})> {
  $$ConceptsTableTableManager(_$AppDatabase db, $ConceptsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConceptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConceptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConceptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> conceptId = const Value.absent(),
            Value<int> sequenceOrder = const Value.absent(),
            Value<String> gradeBand = const Value.absent(),
            Value<String> nameI18nJson = const Value.absent(),
            Value<String?> keyIdeaI18nJson = const Value.absent(),
            Value<String?> workedExampleI18nJson = const Value.absent(),
            Value<String?> commonPitfallI18nJson = const Value.absent(),
            Value<ReviewStatus> lessonReviewStatus = const Value.absent(),
            Value<LearningTrack?> exclusiveTrack = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ConceptsCompanion(
            conceptId: conceptId,
            sequenceOrder: sequenceOrder,
            gradeBand: gradeBand,
            nameI18nJson: nameI18nJson,
            keyIdeaI18nJson: keyIdeaI18nJson,
            workedExampleI18nJson: workedExampleI18nJson,
            commonPitfallI18nJson: commonPitfallI18nJson,
            lessonReviewStatus: lessonReviewStatus,
            exclusiveTrack: exclusiveTrack,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String conceptId,
            required int sequenceOrder,
            required String gradeBand,
            required String nameI18nJson,
            Value<String?> keyIdeaI18nJson = const Value.absent(),
            Value<String?> workedExampleI18nJson = const Value.absent(),
            Value<String?> commonPitfallI18nJson = const Value.absent(),
            Value<ReviewStatus> lessonReviewStatus = const Value.absent(),
            Value<LearningTrack?> exclusiveTrack = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ConceptsCompanion.insert(
            conceptId: conceptId,
            sequenceOrder: sequenceOrder,
            gradeBand: gradeBand,
            nameI18nJson: nameI18nJson,
            keyIdeaI18nJson: keyIdeaI18nJson,
            workedExampleI18nJson: workedExampleI18nJson,
            commonPitfallI18nJson: commonPitfallI18nJson,
            lessonReviewStatus: lessonReviewStatus,
            exclusiveTrack: exclusiveTrack,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ConceptsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {trackConceptsRefs = false,
              dependentLinks = false,
              prerequisiteLinks = false,
              itemsRefs = false,
              misconceptionsRefs = false,
              reviewStatesRefs = false,
              contentFeedbackRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (trackConceptsRefs) db.trackConcepts,
                if (dependentLinks) db.conceptDependencies,
                if (prerequisiteLinks) db.conceptDependencies,
                if (itemsRefs) db.items,
                if (misconceptionsRefs) db.misconceptions,
                if (reviewStatesRefs) db.reviewStates,
                if (contentFeedbackRefs) db.contentFeedback
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (trackConceptsRefs)
                    await $_getPrefetchedData<ConceptRow, $ConceptsTable,
                            TrackConceptRow>(
                        currentTable: table,
                        referencedTable: $$ConceptsTableReferences
                            ._trackConceptsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0)
                                .trackConceptsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.conceptId == item.conceptId),
                        typedResults: items),
                  if (dependentLinks)
                    await $_getPrefetchedData<ConceptRow, $ConceptsTable,
                            ConceptDependencyRow>(
                        currentTable: table,
                        referencedTable:
                            $$ConceptsTableReferences._dependentLinksTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0)
                                .dependentLinks,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.conceptId == item.conceptId),
                        typedResults: items),
                  if (prerequisiteLinks)
                    await $_getPrefetchedData<ConceptRow, $ConceptsTable,
                            ConceptDependencyRow>(
                        currentTable: table,
                        referencedTable: $$ConceptsTableReferences
                            ._prerequisiteLinksTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0)
                                .prerequisiteLinks,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems.where(
                                (e) =>
                                    e.prerequisiteConceptId == item.conceptId),
                        typedResults: items),
                  if (itemsRefs)
                    await $_getPrefetchedData<ConceptRow, $ConceptsTable,
                            ItemRow>(
                        currentTable: table,
                        referencedTable:
                            $$ConceptsTableReferences._itemsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0).itemsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.conceptId == item.conceptId),
                        typedResults: items),
                  if (misconceptionsRefs)
                    await $_getPrefetchedData<ConceptRow, $ConceptsTable,
                            MisconceptionRow>(
                        currentTable: table,
                        referencedTable: $$ConceptsTableReferences
                            ._misconceptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0)
                                .misconceptionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems.where(
                                (e) =>
                                    e.remediationConceptId == item.conceptId),
                        typedResults: items),
                  if (reviewStatesRefs)
                    await $_getPrefetchedData<ConceptRow, $ConceptsTable,
                            ReviewStateRow>(
                        currentTable: table,
                        referencedTable: $$ConceptsTableReferences
                            ._reviewStatesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0)
                                .reviewStatesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.conceptId == item.conceptId),
                        typedResults: items),
                  if (contentFeedbackRefs)
                    await $_getPrefetchedData<ConceptRow, $ConceptsTable,
                            ContentFeedbackRow>(
                        currentTable: table,
                        referencedTable: $$ConceptsTableReferences
                            ._contentFeedbackRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ConceptsTableReferences(db, table, p0)
                                .contentFeedbackRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.conceptId == item.conceptId),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ConceptsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ConceptsTable,
    ConceptRow,
    $$ConceptsTableFilterComposer,
    $$ConceptsTableOrderingComposer,
    $$ConceptsTableAnnotationComposer,
    $$ConceptsTableCreateCompanionBuilder,
    $$ConceptsTableUpdateCompanionBuilder,
    (ConceptRow, $$ConceptsTableReferences),
    ConceptRow,
    PrefetchHooks Function(
        {bool trackConceptsRefs,
        bool dependentLinks,
        bool prerequisiteLinks,
        bool itemsRefs,
        bool misconceptionsRefs,
        bool reviewStatesRefs,
        bool contentFeedbackRefs})>;
typedef $$TrackConceptsTableCreateCompanionBuilder = TrackConceptsCompanion
    Function({
  required LearningTrack trackId,
  required String conceptId,
  required int sequenceOrder,
  Value<int> rowid,
});
typedef $$TrackConceptsTableUpdateCompanionBuilder = TrackConceptsCompanion
    Function({
  Value<LearningTrack> trackId,
  Value<String> conceptId,
  Value<int> sequenceOrder,
  Value<int> rowid,
});

final class $$TrackConceptsTableReferences extends BaseReferences<_$AppDatabase,
    $TrackConceptsTable, TrackConceptRow> {
  $$TrackConceptsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ConceptsTable _conceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias($_aliasNameGenerator(
          db.trackConcepts.conceptId, db.concepts.conceptId));

  $$ConceptsTableProcessedTableManager get conceptId {
    final $_column = $_itemColumn<String>('concept_id')!;

    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.conceptId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TrackConceptsTableFilterComposer
    extends Composer<_$AppDatabase, $TrackConceptsTable> {
  $$TrackConceptsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<LearningTrack, LearningTrack, String>
      get trackId => $composableBuilder(
          column: $table.trackId,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get sequenceOrder => $composableBuilder(
      column: $table.sequenceOrder, builder: (column) => ColumnFilters(column));

  $$ConceptsTableFilterComposer get conceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TrackConceptsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrackConceptsTable> {
  $$TrackConceptsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get trackId => $composableBuilder(
      column: $table.trackId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sequenceOrder => $composableBuilder(
      column: $table.sequenceOrder,
      builder: (column) => ColumnOrderings(column));

  $$ConceptsTableOrderingComposer get conceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TrackConceptsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrackConceptsTable> {
  $$TrackConceptsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<LearningTrack, String> get trackId =>
      $composableBuilder(column: $table.trackId, builder: (column) => column);

  GeneratedColumn<int> get sequenceOrder => $composableBuilder(
      column: $table.sequenceOrder, builder: (column) => column);

  $$ConceptsTableAnnotationComposer get conceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$TrackConceptsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TrackConceptsTable,
    TrackConceptRow,
    $$TrackConceptsTableFilterComposer,
    $$TrackConceptsTableOrderingComposer,
    $$TrackConceptsTableAnnotationComposer,
    $$TrackConceptsTableCreateCompanionBuilder,
    $$TrackConceptsTableUpdateCompanionBuilder,
    (TrackConceptRow, $$TrackConceptsTableReferences),
    TrackConceptRow,
    PrefetchHooks Function({bool conceptId})> {
  $$TrackConceptsTableTableManager(_$AppDatabase db, $TrackConceptsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrackConceptsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrackConceptsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrackConceptsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<LearningTrack> trackId = const Value.absent(),
            Value<String> conceptId = const Value.absent(),
            Value<int> sequenceOrder = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TrackConceptsCompanion(
            trackId: trackId,
            conceptId: conceptId,
            sequenceOrder: sequenceOrder,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required LearningTrack trackId,
            required String conceptId,
            required int sequenceOrder,
            Value<int> rowid = const Value.absent(),
          }) =>
              TrackConceptsCompanion.insert(
            trackId: trackId,
            conceptId: conceptId,
            sequenceOrder: sequenceOrder,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$TrackConceptsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({conceptId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (conceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.conceptId,
                    referencedTable:
                        $$TrackConceptsTableReferences._conceptIdTable(db),
                    referencedColumn: $$TrackConceptsTableReferences
                        ._conceptIdTable(db)
                        .conceptId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$TrackConceptsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TrackConceptsTable,
    TrackConceptRow,
    $$TrackConceptsTableFilterComposer,
    $$TrackConceptsTableOrderingComposer,
    $$TrackConceptsTableAnnotationComposer,
    $$TrackConceptsTableCreateCompanionBuilder,
    $$TrackConceptsTableUpdateCompanionBuilder,
    (TrackConceptRow, $$TrackConceptsTableReferences),
    TrackConceptRow,
    PrefetchHooks Function({bool conceptId})>;
typedef $$ConceptDependenciesTableCreateCompanionBuilder
    = ConceptDependenciesCompanion Function({
  required String conceptId,
  required String prerequisiteConceptId,
  Value<int> rowid,
});
typedef $$ConceptDependenciesTableUpdateCompanionBuilder
    = ConceptDependenciesCompanion Function({
  Value<String> conceptId,
  Value<String> prerequisiteConceptId,
  Value<int> rowid,
});

final class $$ConceptDependenciesTableReferences extends BaseReferences<
    _$AppDatabase, $ConceptDependenciesTable, ConceptDependencyRow> {
  $$ConceptDependenciesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ConceptsTable _conceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias($_aliasNameGenerator(
          db.conceptDependencies.conceptId, db.concepts.conceptId));

  $$ConceptsTableProcessedTableManager get conceptId {
    final $_column = $_itemColumn<String>('concept_id')!;

    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.conceptId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ConceptsTable _prerequisiteConceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias($_aliasNameGenerator(
          db.conceptDependencies.prerequisiteConceptId, db.concepts.conceptId));

  $$ConceptsTableProcessedTableManager get prerequisiteConceptId {
    final $_column = $_itemColumn<String>('prerequisite_concept_id')!;

    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.conceptId.sqlEquals($_column));
    final item =
        $_typedResult.readTableOrNull(_prerequisiteConceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ConceptDependenciesTableFilterComposer
    extends Composer<_$AppDatabase, $ConceptDependenciesTable> {
  $$ConceptDependenciesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ConceptsTableFilterComposer get conceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableFilterComposer get prerequisiteConceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prerequisiteConceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ConceptDependenciesTableOrderingComposer
    extends Composer<_$AppDatabase, $ConceptDependenciesTable> {
  $$ConceptDependenciesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ConceptsTableOrderingComposer get conceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableOrderingComposer get prerequisiteConceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prerequisiteConceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ConceptDependenciesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConceptDependenciesTable> {
  $$ConceptDependenciesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  $$ConceptsTableAnnotationComposer get conceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableAnnotationComposer get prerequisiteConceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.prerequisiteConceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ConceptDependenciesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ConceptDependenciesTable,
    ConceptDependencyRow,
    $$ConceptDependenciesTableFilterComposer,
    $$ConceptDependenciesTableOrderingComposer,
    $$ConceptDependenciesTableAnnotationComposer,
    $$ConceptDependenciesTableCreateCompanionBuilder,
    $$ConceptDependenciesTableUpdateCompanionBuilder,
    (ConceptDependencyRow, $$ConceptDependenciesTableReferences),
    ConceptDependencyRow,
    PrefetchHooks Function({bool conceptId, bool prerequisiteConceptId})> {
  $$ConceptDependenciesTableTableManager(
      _$AppDatabase db, $ConceptDependenciesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConceptDependenciesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConceptDependenciesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConceptDependenciesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> conceptId = const Value.absent(),
            Value<String> prerequisiteConceptId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ConceptDependenciesCompanion(
            conceptId: conceptId,
            prerequisiteConceptId: prerequisiteConceptId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String conceptId,
            required String prerequisiteConceptId,
            Value<int> rowid = const Value.absent(),
          }) =>
              ConceptDependenciesCompanion.insert(
            conceptId: conceptId,
            prerequisiteConceptId: prerequisiteConceptId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ConceptDependenciesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {conceptId = false, prerequisiteConceptId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (conceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.conceptId,
                    referencedTable: $$ConceptDependenciesTableReferences
                        ._conceptIdTable(db),
                    referencedColumn: $$ConceptDependenciesTableReferences
                        ._conceptIdTable(db)
                        .conceptId,
                  ) as T;
                }
                if (prerequisiteConceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.prerequisiteConceptId,
                    referencedTable: $$ConceptDependenciesTableReferences
                        ._prerequisiteConceptIdTable(db),
                    referencedColumn: $$ConceptDependenciesTableReferences
                        ._prerequisiteConceptIdTable(db)
                        .conceptId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ConceptDependenciesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ConceptDependenciesTable,
    ConceptDependencyRow,
    $$ConceptDependenciesTableFilterComposer,
    $$ConceptDependenciesTableOrderingComposer,
    $$ConceptDependenciesTableAnnotationComposer,
    $$ConceptDependenciesTableCreateCompanionBuilder,
    $$ConceptDependenciesTableUpdateCompanionBuilder,
    (ConceptDependencyRow, $$ConceptDependenciesTableReferences),
    ConceptDependencyRow,
    PrefetchHooks Function({bool conceptId, bool prerequisiteConceptId})>;
typedef $$ItemsTableCreateCompanionBuilder = ItemsCompanion Function({
  required String itemId,
  required String conceptId,
  required ItemTemplate template,
  required ItemPurpose itemPurpose,
  required String promptI18nJson,
  Value<String> glossaryIdsJson,
  Value<String> paramsJson,
  required String answerJson,
  required LicenseType licenseType,
  required String sourceReference,
  Value<ReviewStatus> reviewStatus,
  Value<int> rowid,
});
typedef $$ItemsTableUpdateCompanionBuilder = ItemsCompanion Function({
  Value<String> itemId,
  Value<String> conceptId,
  Value<ItemTemplate> template,
  Value<ItemPurpose> itemPurpose,
  Value<String> promptI18nJson,
  Value<String> glossaryIdsJson,
  Value<String> paramsJson,
  Value<String> answerJson,
  Value<LicenseType> licenseType,
  Value<String> sourceReference,
  Value<ReviewStatus> reviewStatus,
  Value<int> rowid,
});

final class $$ItemsTableReferences
    extends BaseReferences<_$AppDatabase, $ItemsTable, ItemRow> {
  $$ItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ConceptsTable _conceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias(
          $_aliasNameGenerator(db.items.conceptId, db.concepts.conceptId));

  $$ConceptsTableProcessedTableManager get conceptId {
    final $_column = $_itemColumn<String>('concept_id')!;

    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.conceptId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$ItemStepsTable, List<ItemStepRow>>
      _itemStepsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.itemSteps,
              aliasName:
                  $_aliasNameGenerator(db.items.itemId, db.itemSteps.itemId));

  $$ItemStepsTableProcessedTableManager get itemStepsRefs {
    final manager = $$ItemStepsTableTableManager($_db, $_db.itemSteps).filter(
        (f) => f.itemId.itemId.sqlEquals($_itemColumn<String>('item_id')!));

    final cache = $_typedResult.readTableOrNull(_itemStepsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AttemptEventsTable, List<AttemptEventRow>>
      _attemptEventsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attemptEvents,
              aliasName: $_aliasNameGenerator(
                  db.items.itemId, db.attemptEvents.itemId));

  $$AttemptEventsTableProcessedTableManager get attemptEventsRefs {
    final manager = $$AttemptEventsTableTableManager($_db, $_db.attemptEvents)
        .filter(
            (f) => f.itemId.itemId.sqlEquals($_itemColumn<String>('item_id')!));

    final cache = $_typedResult.readTableOrNull(_attemptEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ContentFeedbackTable, List<ContentFeedbackRow>>
      _contentFeedbackRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.contentFeedback,
              aliasName: $_aliasNameGenerator(
                  db.items.itemId, db.contentFeedback.itemId));

  $$ContentFeedbackTableProcessedTableManager get contentFeedbackRefs {
    final manager =
        $$ContentFeedbackTableTableManager($_db, $_db.contentFeedback).filter(
            (f) => f.itemId.itemId.sqlEquals($_itemColumn<String>('item_id')!));

    final cache =
        $_typedResult.readTableOrNull(_contentFeedbackRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ActiveSessionSnapshotsTable,
      List<ActiveSessionSnapshotRow>> _activeSessionSnapshotsRefsTable(
          _$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.activeSessionSnapshots,
          aliasName: $_aliasNameGenerator(
              db.items.itemId, db.activeSessionSnapshots.itemId));

  $$ActiveSessionSnapshotsTableProcessedTableManager
      get activeSessionSnapshotsRefs {
    final manager = $$ActiveSessionSnapshotsTableTableManager(
            $_db, $_db.activeSessionSnapshots)
        .filter(
            (f) => f.itemId.itemId.sqlEquals($_itemColumn<String>('item_id')!));

    final cache =
        $_typedResult.readTableOrNull(_activeSessionSnapshotsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ItemsTableFilterComposer extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get itemId => $composableBuilder(
      column: $table.itemId, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ItemTemplate, ItemTemplate, String>
      get template => $composableBuilder(
          column: $table.template,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<ItemPurpose, ItemPurpose, String>
      get itemPurpose => $composableBuilder(
          column: $table.itemPurpose,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get promptI18nJson => $composableBuilder(
      column: $table.promptI18nJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get glossaryIdsJson => $composableBuilder(
      column: $table.glossaryIdsJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get paramsJson => $composableBuilder(
      column: $table.paramsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get answerJson => $composableBuilder(
      column: $table.answerJson, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<LicenseType, LicenseType, String>
      get licenseType => $composableBuilder(
          column: $table.licenseType,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get sourceReference => $composableBuilder(
      column: $table.sourceReference,
      builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ReviewStatus, ReviewStatus, String>
      get reviewStatus => $composableBuilder(
          column: $table.reviewStatus,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  $$ConceptsTableFilterComposer get conceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> itemStepsRefs(
      Expression<bool> Function($$ItemStepsTableFilterComposer f) f) {
    final $$ItemStepsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.itemSteps,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemStepsTableFilterComposer(
              $db: $db,
              $table: $db.itemSteps,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> attemptEventsRefs(
      Expression<bool> Function($$AttemptEventsTableFilterComposer f) f) {
    final $$AttemptEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.attemptEvents,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptEventsTableFilterComposer(
              $db: $db,
              $table: $db.attemptEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> contentFeedbackRefs(
      Expression<bool> Function($$ContentFeedbackTableFilterComposer f) f) {
    final $$ContentFeedbackTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.contentFeedback,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ContentFeedbackTableFilterComposer(
              $db: $db,
              $table: $db.contentFeedback,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> activeSessionSnapshotsRefs(
      Expression<bool> Function($$ActiveSessionSnapshotsTableFilterComposer f)
          f) {
    final $$ActiveSessionSnapshotsTableFilterComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.itemId,
            referencedTable: $db.activeSessionSnapshots,
            getReferencedColumn: (t) => t.itemId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ActiveSessionSnapshotsTableFilterComposer(
                  $db: $db,
                  $table: $db.activeSessionSnapshots,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get itemId => $composableBuilder(
      column: $table.itemId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get template => $composableBuilder(
      column: $table.template, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get itemPurpose => $composableBuilder(
      column: $table.itemPurpose, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get promptI18nJson => $composableBuilder(
      column: $table.promptI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get glossaryIdsJson => $composableBuilder(
      column: $table.glossaryIdsJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paramsJson => $composableBuilder(
      column: $table.paramsJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get answerJson => $composableBuilder(
      column: $table.answerJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get licenseType => $composableBuilder(
      column: $table.licenseType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get sourceReference => $composableBuilder(
      column: $table.sourceReference,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reviewStatus => $composableBuilder(
      column: $table.reviewStatus,
      builder: (column) => ColumnOrderings(column));

  $$ConceptsTableOrderingComposer get conceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get itemId =>
      $composableBuilder(column: $table.itemId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ItemTemplate, String> get template =>
      $composableBuilder(column: $table.template, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ItemPurpose, String> get itemPurpose =>
      $composableBuilder(
          column: $table.itemPurpose, builder: (column) => column);

  GeneratedColumn<String> get promptI18nJson => $composableBuilder(
      column: $table.promptI18nJson, builder: (column) => column);

  GeneratedColumn<String> get glossaryIdsJson => $composableBuilder(
      column: $table.glossaryIdsJson, builder: (column) => column);

  GeneratedColumn<String> get paramsJson => $composableBuilder(
      column: $table.paramsJson, builder: (column) => column);

  GeneratedColumn<String> get answerJson => $composableBuilder(
      column: $table.answerJson, builder: (column) => column);

  GeneratedColumnWithTypeConverter<LicenseType, String> get licenseType =>
      $composableBuilder(
          column: $table.licenseType, builder: (column) => column);

  GeneratedColumn<String> get sourceReference => $composableBuilder(
      column: $table.sourceReference, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ReviewStatus, String> get reviewStatus =>
      $composableBuilder(
          column: $table.reviewStatus, builder: (column) => column);

  $$ConceptsTableAnnotationComposer get conceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> itemStepsRefs<T extends Object>(
      Expression<T> Function($$ItemStepsTableAnnotationComposer a) f) {
    final $$ItemStepsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.itemSteps,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemStepsTableAnnotationComposer(
              $db: $db,
              $table: $db.itemSteps,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> attemptEventsRefs<T extends Object>(
      Expression<T> Function($$AttemptEventsTableAnnotationComposer a) f) {
    final $$AttemptEventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.attemptEvents,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptEventsTableAnnotationComposer(
              $db: $db,
              $table: $db.attemptEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> contentFeedbackRefs<T extends Object>(
      Expression<T> Function($$ContentFeedbackTableAnnotationComposer a) f) {
    final $$ContentFeedbackTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.contentFeedback,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ContentFeedbackTableAnnotationComposer(
              $db: $db,
              $table: $db.contentFeedback,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> activeSessionSnapshotsRefs<T extends Object>(
      Expression<T> Function($$ActiveSessionSnapshotsTableAnnotationComposer a)
          f) {
    final $$ActiveSessionSnapshotsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.itemId,
            referencedTable: $db.activeSessionSnapshots,
            getReferencedColumn: (t) => t.itemId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$ActiveSessionSnapshotsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.activeSessionSnapshots,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }
}

class $$ItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ItemsTable,
    ItemRow,
    $$ItemsTableFilterComposer,
    $$ItemsTableOrderingComposer,
    $$ItemsTableAnnotationComposer,
    $$ItemsTableCreateCompanionBuilder,
    $$ItemsTableUpdateCompanionBuilder,
    (ItemRow, $$ItemsTableReferences),
    ItemRow,
    PrefetchHooks Function(
        {bool conceptId,
        bool itemStepsRefs,
        bool attemptEventsRefs,
        bool contentFeedbackRefs,
        bool activeSessionSnapshotsRefs})> {
  $$ItemsTableTableManager(_$AppDatabase db, $ItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> itemId = const Value.absent(),
            Value<String> conceptId = const Value.absent(),
            Value<ItemTemplate> template = const Value.absent(),
            Value<ItemPurpose> itemPurpose = const Value.absent(),
            Value<String> promptI18nJson = const Value.absent(),
            Value<String> glossaryIdsJson = const Value.absent(),
            Value<String> paramsJson = const Value.absent(),
            Value<String> answerJson = const Value.absent(),
            Value<LicenseType> licenseType = const Value.absent(),
            Value<String> sourceReference = const Value.absent(),
            Value<ReviewStatus> reviewStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ItemsCompanion(
            itemId: itemId,
            conceptId: conceptId,
            template: template,
            itemPurpose: itemPurpose,
            promptI18nJson: promptI18nJson,
            glossaryIdsJson: glossaryIdsJson,
            paramsJson: paramsJson,
            answerJson: answerJson,
            licenseType: licenseType,
            sourceReference: sourceReference,
            reviewStatus: reviewStatus,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String itemId,
            required String conceptId,
            required ItemTemplate template,
            required ItemPurpose itemPurpose,
            required String promptI18nJson,
            Value<String> glossaryIdsJson = const Value.absent(),
            Value<String> paramsJson = const Value.absent(),
            required String answerJson,
            required LicenseType licenseType,
            required String sourceReference,
            Value<ReviewStatus> reviewStatus = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ItemsCompanion.insert(
            itemId: itemId,
            conceptId: conceptId,
            template: template,
            itemPurpose: itemPurpose,
            promptI18nJson: promptI18nJson,
            glossaryIdsJson: glossaryIdsJson,
            paramsJson: paramsJson,
            answerJson: answerJson,
            licenseType: licenseType,
            sourceReference: sourceReference,
            reviewStatus: reviewStatus,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$ItemsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {conceptId = false,
              itemStepsRefs = false,
              attemptEventsRefs = false,
              contentFeedbackRefs = false,
              activeSessionSnapshotsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (itemStepsRefs) db.itemSteps,
                if (attemptEventsRefs) db.attemptEvents,
                if (contentFeedbackRefs) db.contentFeedback,
                if (activeSessionSnapshotsRefs) db.activeSessionSnapshots
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (conceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.conceptId,
                    referencedTable: $$ItemsTableReferences._conceptIdTable(db),
                    referencedColumn:
                        $$ItemsTableReferences._conceptIdTable(db).conceptId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (itemStepsRefs)
                    await $_getPrefetchedData<ItemRow, $ItemsTable,
                            ItemStepRow>(
                        currentTable: table,
                        referencedTable:
                            $$ItemsTableReferences._itemStepsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ItemsTableReferences(db, table, p0).itemStepsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.itemId == item.itemId),
                        typedResults: items),
                  if (attemptEventsRefs)
                    await $_getPrefetchedData<ItemRow, $ItemsTable,
                            AttemptEventRow>(
                        currentTable: table,
                        referencedTable:
                            $$ItemsTableReferences._attemptEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ItemsTableReferences(db, table, p0)
                                .attemptEventsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.itemId == item.itemId),
                        typedResults: items),
                  if (contentFeedbackRefs)
                    await $_getPrefetchedData<ItemRow, $ItemsTable,
                            ContentFeedbackRow>(
                        currentTable: table,
                        referencedTable: $$ItemsTableReferences
                            ._contentFeedbackRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ItemsTableReferences(db, table, p0)
                                .contentFeedbackRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.itemId == item.itemId),
                        typedResults: items),
                  if (activeSessionSnapshotsRefs)
                    await $_getPrefetchedData<ItemRow, $ItemsTable,
                            ActiveSessionSnapshotRow>(
                        currentTable: table,
                        referencedTable: $$ItemsTableReferences
                            ._activeSessionSnapshotsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$ItemsTableReferences(db, table, p0)
                                .activeSessionSnapshotsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.itemId == item.itemId),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$ItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ItemsTable,
    ItemRow,
    $$ItemsTableFilterComposer,
    $$ItemsTableOrderingComposer,
    $$ItemsTableAnnotationComposer,
    $$ItemsTableCreateCompanionBuilder,
    $$ItemsTableUpdateCompanionBuilder,
    (ItemRow, $$ItemsTableReferences),
    ItemRow,
    PrefetchHooks Function(
        {bool conceptId,
        bool itemStepsRefs,
        bool attemptEventsRefs,
        bool contentFeedbackRefs,
        bool activeSessionSnapshotsRefs})>;
typedef $$ItemStepsTableCreateCompanionBuilder = ItemStepsCompanion Function({
  required String itemId,
  required int stepIndex,
  required String stepId,
  required String expectedBlocksJson,
  Value<String> hintsI18nJson,
  Value<String> misconceptionIdsJson,
  Value<int> rowid,
});
typedef $$ItemStepsTableUpdateCompanionBuilder = ItemStepsCompanion Function({
  Value<String> itemId,
  Value<int> stepIndex,
  Value<String> stepId,
  Value<String> expectedBlocksJson,
  Value<String> hintsI18nJson,
  Value<String> misconceptionIdsJson,
  Value<int> rowid,
});

final class $$ItemStepsTableReferences
    extends BaseReferences<_$AppDatabase, $ItemStepsTable, ItemStepRow> {
  $$ItemStepsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items
      .createAlias($_aliasNameGenerator(db.itemSteps.itemId, db.items.itemId));

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<String>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items)
        .filter((f) => f.itemId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ItemStepsTableFilterComposer
    extends Composer<_$AppDatabase, $ItemStepsTable> {
  $$ItemStepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get stepIndex => $composableBuilder(
      column: $table.stepIndex, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stepId => $composableBuilder(
      column: $table.stepId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get expectedBlocksJson => $composableBuilder(
      column: $table.expectedBlocksJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hintsI18nJson => $composableBuilder(
      column: $table.hintsI18nJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get misconceptionIdsJson => $composableBuilder(
      column: $table.misconceptionIdsJson,
      builder: (column) => ColumnFilters(column));

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableFilterComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ItemStepsTableOrderingComposer
    extends Composer<_$AppDatabase, $ItemStepsTable> {
  $$ItemStepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get stepIndex => $composableBuilder(
      column: $table.stepIndex, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stepId => $composableBuilder(
      column: $table.stepId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get expectedBlocksJson => $composableBuilder(
      column: $table.expectedBlocksJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hintsI18nJson => $composableBuilder(
      column: $table.hintsI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get misconceptionIdsJson => $composableBuilder(
      column: $table.misconceptionIdsJson,
      builder: (column) => ColumnOrderings(column));

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableOrderingComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ItemStepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ItemStepsTable> {
  $$ItemStepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get stepIndex =>
      $composableBuilder(column: $table.stepIndex, builder: (column) => column);

  GeneratedColumn<String> get stepId =>
      $composableBuilder(column: $table.stepId, builder: (column) => column);

  GeneratedColumn<String> get expectedBlocksJson => $composableBuilder(
      column: $table.expectedBlocksJson, builder: (column) => column);

  GeneratedColumn<String> get hintsI18nJson => $composableBuilder(
      column: $table.hintsI18nJson, builder: (column) => column);

  GeneratedColumn<String> get misconceptionIdsJson => $composableBuilder(
      column: $table.misconceptionIdsJson, builder: (column) => column);

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ItemStepsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ItemStepsTable,
    ItemStepRow,
    $$ItemStepsTableFilterComposer,
    $$ItemStepsTableOrderingComposer,
    $$ItemStepsTableAnnotationComposer,
    $$ItemStepsTableCreateCompanionBuilder,
    $$ItemStepsTableUpdateCompanionBuilder,
    (ItemStepRow, $$ItemStepsTableReferences),
    ItemStepRow,
    PrefetchHooks Function({bool itemId})> {
  $$ItemStepsTableTableManager(_$AppDatabase db, $ItemStepsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ItemStepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ItemStepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ItemStepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> itemId = const Value.absent(),
            Value<int> stepIndex = const Value.absent(),
            Value<String> stepId = const Value.absent(),
            Value<String> expectedBlocksJson = const Value.absent(),
            Value<String> hintsI18nJson = const Value.absent(),
            Value<String> misconceptionIdsJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ItemStepsCompanion(
            itemId: itemId,
            stepIndex: stepIndex,
            stepId: stepId,
            expectedBlocksJson: expectedBlocksJson,
            hintsI18nJson: hintsI18nJson,
            misconceptionIdsJson: misconceptionIdsJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String itemId,
            required int stepIndex,
            required String stepId,
            required String expectedBlocksJson,
            Value<String> hintsI18nJson = const Value.absent(),
            Value<String> misconceptionIdsJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ItemStepsCompanion.insert(
            itemId: itemId,
            stepIndex: stepIndex,
            stepId: stepId,
            expectedBlocksJson: expectedBlocksJson,
            hintsI18nJson: hintsI18nJson,
            misconceptionIdsJson: misconceptionIdsJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ItemStepsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (itemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.itemId,
                    referencedTable:
                        $$ItemStepsTableReferences._itemIdTable(db),
                    referencedColumn:
                        $$ItemStepsTableReferences._itemIdTable(db).itemId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ItemStepsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ItemStepsTable,
    ItemStepRow,
    $$ItemStepsTableFilterComposer,
    $$ItemStepsTableOrderingComposer,
    $$ItemStepsTableAnnotationComposer,
    $$ItemStepsTableCreateCompanionBuilder,
    $$ItemStepsTableUpdateCompanionBuilder,
    (ItemStepRow, $$ItemStepsTableReferences),
    ItemStepRow,
    PrefetchHooks Function({bool itemId})>;
typedef $$MisconceptionsTableCreateCompanionBuilder = MisconceptionsCompanion
    Function({
  required String misconceptionId,
  required String descriptionI18nJson,
  required String learnerHintI18nJson,
  required String tutorQuestionI18nJson,
  Value<String?> remediationConceptId,
  Value<int> rowid,
});
typedef $$MisconceptionsTableUpdateCompanionBuilder = MisconceptionsCompanion
    Function({
  Value<String> misconceptionId,
  Value<String> descriptionI18nJson,
  Value<String> learnerHintI18nJson,
  Value<String> tutorQuestionI18nJson,
  Value<String?> remediationConceptId,
  Value<int> rowid,
});

final class $$MisconceptionsTableReferences extends BaseReferences<
    _$AppDatabase, $MisconceptionsTable, MisconceptionRow> {
  $$MisconceptionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $ConceptsTable _remediationConceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias($_aliasNameGenerator(
          db.misconceptions.remediationConceptId, db.concepts.conceptId));

  $$ConceptsTableProcessedTableManager? get remediationConceptId {
    final $_column = $_itemColumn<String>('remediation_concept_id');
    if ($_column == null) return null;
    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.conceptId.sqlEquals($_column));
    final item =
        $_typedResult.readTableOrNull(_remediationConceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$MisconceptionsTableFilterComposer
    extends Composer<_$AppDatabase, $MisconceptionsTable> {
  $$MisconceptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get misconceptionId => $composableBuilder(
      column: $table.misconceptionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get descriptionI18nJson => $composableBuilder(
      column: $table.descriptionI18nJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get learnerHintI18nJson => $composableBuilder(
      column: $table.learnerHintI18nJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get tutorQuestionI18nJson => $composableBuilder(
      column: $table.tutorQuestionI18nJson,
      builder: (column) => ColumnFilters(column));

  $$ConceptsTableFilterComposer get remediationConceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.remediationConceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MisconceptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $MisconceptionsTable> {
  $$MisconceptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get misconceptionId => $composableBuilder(
      column: $table.misconceptionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get descriptionI18nJson => $composableBuilder(
      column: $table.descriptionI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get learnerHintI18nJson => $composableBuilder(
      column: $table.learnerHintI18nJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get tutorQuestionI18nJson => $composableBuilder(
      column: $table.tutorQuestionI18nJson,
      builder: (column) => ColumnOrderings(column));

  $$ConceptsTableOrderingComposer get remediationConceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.remediationConceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MisconceptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MisconceptionsTable> {
  $$MisconceptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get misconceptionId => $composableBuilder(
      column: $table.misconceptionId, builder: (column) => column);

  GeneratedColumn<String> get descriptionI18nJson => $composableBuilder(
      column: $table.descriptionI18nJson, builder: (column) => column);

  GeneratedColumn<String> get learnerHintI18nJson => $composableBuilder(
      column: $table.learnerHintI18nJson, builder: (column) => column);

  GeneratedColumn<String> get tutorQuestionI18nJson => $composableBuilder(
      column: $table.tutorQuestionI18nJson, builder: (column) => column);

  $$ConceptsTableAnnotationComposer get remediationConceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.remediationConceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$MisconceptionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $MisconceptionsTable,
    MisconceptionRow,
    $$MisconceptionsTableFilterComposer,
    $$MisconceptionsTableOrderingComposer,
    $$MisconceptionsTableAnnotationComposer,
    $$MisconceptionsTableCreateCompanionBuilder,
    $$MisconceptionsTableUpdateCompanionBuilder,
    (MisconceptionRow, $$MisconceptionsTableReferences),
    MisconceptionRow,
    PrefetchHooks Function({bool remediationConceptId})> {
  $$MisconceptionsTableTableManager(
      _$AppDatabase db, $MisconceptionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MisconceptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MisconceptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MisconceptionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> misconceptionId = const Value.absent(),
            Value<String> descriptionI18nJson = const Value.absent(),
            Value<String> learnerHintI18nJson = const Value.absent(),
            Value<String> tutorQuestionI18nJson = const Value.absent(),
            Value<String?> remediationConceptId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MisconceptionsCompanion(
            misconceptionId: misconceptionId,
            descriptionI18nJson: descriptionI18nJson,
            learnerHintI18nJson: learnerHintI18nJson,
            tutorQuestionI18nJson: tutorQuestionI18nJson,
            remediationConceptId: remediationConceptId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String misconceptionId,
            required String descriptionI18nJson,
            required String learnerHintI18nJson,
            required String tutorQuestionI18nJson,
            Value<String?> remediationConceptId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              MisconceptionsCompanion.insert(
            misconceptionId: misconceptionId,
            descriptionI18nJson: descriptionI18nJson,
            learnerHintI18nJson: learnerHintI18nJson,
            tutorQuestionI18nJson: tutorQuestionI18nJson,
            remediationConceptId: remediationConceptId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$MisconceptionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({remediationConceptId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (remediationConceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.remediationConceptId,
                    referencedTable: $$MisconceptionsTableReferences
                        ._remediationConceptIdTable(db),
                    referencedColumn: $$MisconceptionsTableReferences
                        ._remediationConceptIdTable(db)
                        .conceptId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$MisconceptionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $MisconceptionsTable,
    MisconceptionRow,
    $$MisconceptionsTableFilterComposer,
    $$MisconceptionsTableOrderingComposer,
    $$MisconceptionsTableAnnotationComposer,
    $$MisconceptionsTableCreateCompanionBuilder,
    $$MisconceptionsTableUpdateCompanionBuilder,
    (MisconceptionRow, $$MisconceptionsTableReferences),
    MisconceptionRow,
    PrefetchHooks Function({bool remediationConceptId})>;
typedef $$GlossaryTermsTableCreateCompanionBuilder = GlossaryTermsCompanion
    Function({
  required String termId,
  required String category,
  required String translationsJson,
  Value<int> rowid,
});
typedef $$GlossaryTermsTableUpdateCompanionBuilder = GlossaryTermsCompanion
    Function({
  Value<String> termId,
  Value<String> category,
  Value<String> translationsJson,
  Value<int> rowid,
});

class $$GlossaryTermsTableFilterComposer
    extends Composer<_$AppDatabase, $GlossaryTermsTable> {
  $$GlossaryTermsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get termId => $composableBuilder(
      column: $table.termId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson,
      builder: (column) => ColumnFilters(column));
}

class $$GlossaryTermsTableOrderingComposer
    extends Composer<_$AppDatabase, $GlossaryTermsTable> {
  $$GlossaryTermsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get termId => $composableBuilder(
      column: $table.termId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category => $composableBuilder(
      column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson,
      builder: (column) => ColumnOrderings(column));
}

class $$GlossaryTermsTableAnnotationComposer
    extends Composer<_$AppDatabase, $GlossaryTermsTable> {
  $$GlossaryTermsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get termId =>
      $composableBuilder(column: $table.termId, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get translationsJson => $composableBuilder(
      column: $table.translationsJson, builder: (column) => column);
}

class $$GlossaryTermsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GlossaryTermsTable,
    GlossaryTermRow,
    $$GlossaryTermsTableFilterComposer,
    $$GlossaryTermsTableOrderingComposer,
    $$GlossaryTermsTableAnnotationComposer,
    $$GlossaryTermsTableCreateCompanionBuilder,
    $$GlossaryTermsTableUpdateCompanionBuilder,
    (
      GlossaryTermRow,
      BaseReferences<_$AppDatabase, $GlossaryTermsTable, GlossaryTermRow>
    ),
    GlossaryTermRow,
    PrefetchHooks Function()> {
  $$GlossaryTermsTableTableManager(_$AppDatabase db, $GlossaryTermsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GlossaryTermsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GlossaryTermsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GlossaryTermsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> termId = const Value.absent(),
            Value<String> category = const Value.absent(),
            Value<String> translationsJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GlossaryTermsCompanion(
            termId: termId,
            category: category,
            translationsJson: translationsJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String termId,
            required String category,
            required String translationsJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              GlossaryTermsCompanion.insert(
            termId: termId,
            category: category,
            translationsJson: translationsJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$GlossaryTermsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $GlossaryTermsTable,
    GlossaryTermRow,
    $$GlossaryTermsTableFilterComposer,
    $$GlossaryTermsTableOrderingComposer,
    $$GlossaryTermsTableAnnotationComposer,
    $$GlossaryTermsTableCreateCompanionBuilder,
    $$GlossaryTermsTableUpdateCompanionBuilder,
    (
      GlossaryTermRow,
      BaseReferences<_$AppDatabase, $GlossaryTermsTable, GlossaryTermRow>
    ),
    GlossaryTermRow,
    PrefetchHooks Function()>;
typedef $$ReviewStatesTableCreateCompanionBuilder = ReviewStatesCompanion
    Function({
  required String profileId,
  required String conceptId,
  Value<double> proceduralMasteryPct,
  Value<double> conceptualMasteryPct,
  Value<double> fsrsStability,
  Value<double> fsrsDifficulty,
  Value<int> fsrsReps,
  Value<int> fsrsLapses,
  Value<int?> nextReviewAt,
  Value<int?> lastReviewedAt,
  Value<int> rowid,
});
typedef $$ReviewStatesTableUpdateCompanionBuilder = ReviewStatesCompanion
    Function({
  Value<String> profileId,
  Value<String> conceptId,
  Value<double> proceduralMasteryPct,
  Value<double> conceptualMasteryPct,
  Value<double> fsrsStability,
  Value<double> fsrsDifficulty,
  Value<int> fsrsReps,
  Value<int> fsrsLapses,
  Value<int?> nextReviewAt,
  Value<int?> lastReviewedAt,
  Value<int> rowid,
});

final class $$ReviewStatesTableReferences
    extends BaseReferences<_$AppDatabase, $ReviewStatesTable, ReviewStateRow> {
  $$ReviewStatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LearnerProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.reviewStates.profileId, db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ConceptsTable _conceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias($_aliasNameGenerator(
          db.reviewStates.conceptId, db.concepts.conceptId));

  $$ConceptsTableProcessedTableManager get conceptId {
    final $_column = $_itemColumn<String>('concept_id')!;

    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.conceptId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ReviewStatesTableFilterComposer
    extends Composer<_$AppDatabase, $ReviewStatesTable> {
  $$ReviewStatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<double> get proceduralMasteryPct => $composableBuilder(
      column: $table.proceduralMasteryPct,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get conceptualMasteryPct => $composableBuilder(
      column: $table.conceptualMasteryPct,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fsrsStability => $composableBuilder(
      column: $table.fsrsStability, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get fsrsDifficulty => $composableBuilder(
      column: $table.fsrsDifficulty,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fsrsReps => $composableBuilder(
      column: $table.fsrsReps, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get fsrsLapses => $composableBuilder(
      column: $table.fsrsLapses, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get nextReviewAt => $composableBuilder(
      column: $table.nextReviewAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt,
      builder: (column) => ColumnFilters(column));

  $$LearnerProfilesTableFilterComposer get profileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableFilterComposer get conceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReviewStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $ReviewStatesTable> {
  $$ReviewStatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<double> get proceduralMasteryPct => $composableBuilder(
      column: $table.proceduralMasteryPct,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get conceptualMasteryPct => $composableBuilder(
      column: $table.conceptualMasteryPct,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fsrsStability => $composableBuilder(
      column: $table.fsrsStability,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get fsrsDifficulty => $composableBuilder(
      column: $table.fsrsDifficulty,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fsrsReps => $composableBuilder(
      column: $table.fsrsReps, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get fsrsLapses => $composableBuilder(
      column: $table.fsrsLapses, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get nextReviewAt => $composableBuilder(
      column: $table.nextReviewAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt,
      builder: (column) => ColumnOrderings(column));

  $$LearnerProfilesTableOrderingComposer get profileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableOrderingComposer get conceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReviewStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReviewStatesTable> {
  $$ReviewStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<double> get proceduralMasteryPct => $composableBuilder(
      column: $table.proceduralMasteryPct, builder: (column) => column);

  GeneratedColumn<double> get conceptualMasteryPct => $composableBuilder(
      column: $table.conceptualMasteryPct, builder: (column) => column);

  GeneratedColumn<double> get fsrsStability => $composableBuilder(
      column: $table.fsrsStability, builder: (column) => column);

  GeneratedColumn<double> get fsrsDifficulty => $composableBuilder(
      column: $table.fsrsDifficulty, builder: (column) => column);

  GeneratedColumn<int> get fsrsReps =>
      $composableBuilder(column: $table.fsrsReps, builder: (column) => column);

  GeneratedColumn<int> get fsrsLapses => $composableBuilder(
      column: $table.fsrsLapses, builder: (column) => column);

  GeneratedColumn<int> get nextReviewAt => $composableBuilder(
      column: $table.nextReviewAt, builder: (column) => column);

  GeneratedColumn<int> get lastReviewedAt => $composableBuilder(
      column: $table.lastReviewedAt, builder: (column) => column);

  $$LearnerProfilesTableAnnotationComposer get profileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableAnnotationComposer get conceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ReviewStatesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ReviewStatesTable,
    ReviewStateRow,
    $$ReviewStatesTableFilterComposer,
    $$ReviewStatesTableOrderingComposer,
    $$ReviewStatesTableAnnotationComposer,
    $$ReviewStatesTableCreateCompanionBuilder,
    $$ReviewStatesTableUpdateCompanionBuilder,
    (ReviewStateRow, $$ReviewStatesTableReferences),
    ReviewStateRow,
    PrefetchHooks Function({bool profileId, bool conceptId})> {
  $$ReviewStatesTableTableManager(_$AppDatabase db, $ReviewStatesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReviewStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReviewStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReviewStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> conceptId = const Value.absent(),
            Value<double> proceduralMasteryPct = const Value.absent(),
            Value<double> conceptualMasteryPct = const Value.absent(),
            Value<double> fsrsStability = const Value.absent(),
            Value<double> fsrsDifficulty = const Value.absent(),
            Value<int> fsrsReps = const Value.absent(),
            Value<int> fsrsLapses = const Value.absent(),
            Value<int?> nextReviewAt = const Value.absent(),
            Value<int?> lastReviewedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ReviewStatesCompanion(
            profileId: profileId,
            conceptId: conceptId,
            proceduralMasteryPct: proceduralMasteryPct,
            conceptualMasteryPct: conceptualMasteryPct,
            fsrsStability: fsrsStability,
            fsrsDifficulty: fsrsDifficulty,
            fsrsReps: fsrsReps,
            fsrsLapses: fsrsLapses,
            nextReviewAt: nextReviewAt,
            lastReviewedAt: lastReviewedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String conceptId,
            Value<double> proceduralMasteryPct = const Value.absent(),
            Value<double> conceptualMasteryPct = const Value.absent(),
            Value<double> fsrsStability = const Value.absent(),
            Value<double> fsrsDifficulty = const Value.absent(),
            Value<int> fsrsReps = const Value.absent(),
            Value<int> fsrsLapses = const Value.absent(),
            Value<int?> nextReviewAt = const Value.absent(),
            Value<int?> lastReviewedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ReviewStatesCompanion.insert(
            profileId: profileId,
            conceptId: conceptId,
            proceduralMasteryPct: proceduralMasteryPct,
            conceptualMasteryPct: conceptualMasteryPct,
            fsrsStability: fsrsStability,
            fsrsDifficulty: fsrsDifficulty,
            fsrsReps: fsrsReps,
            fsrsLapses: fsrsLapses,
            nextReviewAt: nextReviewAt,
            lastReviewedAt: lastReviewedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ReviewStatesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({profileId = false, conceptId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable:
                        $$ReviewStatesTableReferences._profileIdTable(db),
                    referencedColumn: $$ReviewStatesTableReferences
                        ._profileIdTable(db)
                        .profileId,
                  ) as T;
                }
                if (conceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.conceptId,
                    referencedTable:
                        $$ReviewStatesTableReferences._conceptIdTable(db),
                    referencedColumn: $$ReviewStatesTableReferences
                        ._conceptIdTable(db)
                        .conceptId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ReviewStatesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ReviewStatesTable,
    ReviewStateRow,
    $$ReviewStatesTableFilterComposer,
    $$ReviewStatesTableOrderingComposer,
    $$ReviewStatesTableAnnotationComposer,
    $$ReviewStatesTableCreateCompanionBuilder,
    $$ReviewStatesTableUpdateCompanionBuilder,
    (ReviewStateRow, $$ReviewStatesTableReferences),
    ReviewStateRow,
    PrefetchHooks Function({bool profileId, bool conceptId})>;
typedef $$PracticeTestRunsTableCreateCompanionBuilder
    = PracticeTestRunsCompanion Function({
  required String runId,
  required String profileId,
  required PracticeSubtest subtest,
  Value<int?> timeLimitMs,
  required String itemIdsJson,
  required int startedAt,
  Value<int?> finishedAt,
  Value<int> rowid,
});
typedef $$PracticeTestRunsTableUpdateCompanionBuilder
    = PracticeTestRunsCompanion Function({
  Value<String> runId,
  Value<String> profileId,
  Value<PracticeSubtest> subtest,
  Value<int?> timeLimitMs,
  Value<String> itemIdsJson,
  Value<int> startedAt,
  Value<int?> finishedAt,
  Value<int> rowid,
});

final class $$PracticeTestRunsTableReferences extends BaseReferences<
    _$AppDatabase, $PracticeTestRunsTable, PracticeTestRunRow> {
  $$PracticeTestRunsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LearnerProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.practiceTestRuns.profileId, db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$AttemptEventsTable, List<AttemptEventRow>>
      _attemptEventsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.attemptEvents,
              aliasName: $_aliasNameGenerator(
                  db.practiceTestRuns.runId, db.attemptEvents.testRunId));

  $$AttemptEventsTableProcessedTableManager get attemptEventsRefs {
    final manager = $$AttemptEventsTableTableManager($_db, $_db.attemptEvents)
        .filter((f) =>
            f.testRunId.runId.sqlEquals($_itemColumn<String>('run_id')!));

    final cache = $_typedResult.readTableOrNull(_attemptEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PracticeTestRunsTableFilterComposer
    extends Composer<_$AppDatabase, $PracticeTestRunsTable> {
  $$PracticeTestRunsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get runId => $composableBuilder(
      column: $table.runId, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<PracticeSubtest, PracticeSubtest, String>
      get subtest => $composableBuilder(
          column: $table.subtest,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get timeLimitMs => $composableBuilder(
      column: $table.timeLimitMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get itemIdsJson => $composableBuilder(
      column: $table.itemIdsJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => ColumnFilters(column));

  $$LearnerProfilesTableFilterComposer get profileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> attemptEventsRefs(
      Expression<bool> Function($$AttemptEventsTableFilterComposer f) f) {
    final $$AttemptEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runId,
        referencedTable: $db.attemptEvents,
        getReferencedColumn: (t) => t.testRunId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptEventsTableFilterComposer(
              $db: $db,
              $table: $db.attemptEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PracticeTestRunsTableOrderingComposer
    extends Composer<_$AppDatabase, $PracticeTestRunsTable> {
  $$PracticeTestRunsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get runId => $composableBuilder(
      column: $table.runId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get subtest => $composableBuilder(
      column: $table.subtest, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get timeLimitMs => $composableBuilder(
      column: $table.timeLimitMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get itemIdsJson => $composableBuilder(
      column: $table.itemIdsJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get startedAt => $composableBuilder(
      column: $table.startedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => ColumnOrderings(column));

  $$LearnerProfilesTableOrderingComposer get profileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$PracticeTestRunsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PracticeTestRunsTable> {
  $$PracticeTestRunsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get runId =>
      $composableBuilder(column: $table.runId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PracticeSubtest, String> get subtest =>
      $composableBuilder(column: $table.subtest, builder: (column) => column);

  GeneratedColumn<int> get timeLimitMs => $composableBuilder(
      column: $table.timeLimitMs, builder: (column) => column);

  GeneratedColumn<String> get itemIdsJson => $composableBuilder(
      column: $table.itemIdsJson, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get finishedAt => $composableBuilder(
      column: $table.finishedAt, builder: (column) => column);

  $$LearnerProfilesTableAnnotationComposer get profileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> attemptEventsRefs<T extends Object>(
      Expression<T> Function($$AttemptEventsTableAnnotationComposer a) f) {
    final $$AttemptEventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.runId,
        referencedTable: $db.attemptEvents,
        getReferencedColumn: (t) => t.testRunId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$AttemptEventsTableAnnotationComposer(
              $db: $db,
              $table: $db.attemptEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$PracticeTestRunsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PracticeTestRunsTable,
    PracticeTestRunRow,
    $$PracticeTestRunsTableFilterComposer,
    $$PracticeTestRunsTableOrderingComposer,
    $$PracticeTestRunsTableAnnotationComposer,
    $$PracticeTestRunsTableCreateCompanionBuilder,
    $$PracticeTestRunsTableUpdateCompanionBuilder,
    (PracticeTestRunRow, $$PracticeTestRunsTableReferences),
    PracticeTestRunRow,
    PrefetchHooks Function({bool profileId, bool attemptEventsRefs})> {
  $$PracticeTestRunsTableTableManager(
      _$AppDatabase db, $PracticeTestRunsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PracticeTestRunsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PracticeTestRunsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PracticeTestRunsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> runId = const Value.absent(),
            Value<String> profileId = const Value.absent(),
            Value<PracticeSubtest> subtest = const Value.absent(),
            Value<int?> timeLimitMs = const Value.absent(),
            Value<String> itemIdsJson = const Value.absent(),
            Value<int> startedAt = const Value.absent(),
            Value<int?> finishedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PracticeTestRunsCompanion(
            runId: runId,
            profileId: profileId,
            subtest: subtest,
            timeLimitMs: timeLimitMs,
            itemIdsJson: itemIdsJson,
            startedAt: startedAt,
            finishedAt: finishedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String runId,
            required String profileId,
            required PracticeSubtest subtest,
            Value<int?> timeLimitMs = const Value.absent(),
            required String itemIdsJson,
            required int startedAt,
            Value<int?> finishedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PracticeTestRunsCompanion.insert(
            runId: runId,
            profileId: profileId,
            subtest: subtest,
            timeLimitMs: timeLimitMs,
            itemIdsJson: itemIdsJson,
            startedAt: startedAt,
            finishedAt: finishedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$PracticeTestRunsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {profileId = false, attemptEventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (attemptEventsRefs) db.attemptEvents
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable:
                        $$PracticeTestRunsTableReferences._profileIdTable(db),
                    referencedColumn: $$PracticeTestRunsTableReferences
                        ._profileIdTable(db)
                        .profileId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (attemptEventsRefs)
                    await $_getPrefetchedData<PracticeTestRunRow,
                            $PracticeTestRunsTable, AttemptEventRow>(
                        currentTable: table,
                        referencedTable: $$PracticeTestRunsTableReferences
                            ._attemptEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$PracticeTestRunsTableReferences(db, table, p0)
                                .attemptEventsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.testRunId == item.runId),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$PracticeTestRunsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $PracticeTestRunsTable,
    PracticeTestRunRow,
    $$PracticeTestRunsTableFilterComposer,
    $$PracticeTestRunsTableOrderingComposer,
    $$PracticeTestRunsTableAnnotationComposer,
    $$PracticeTestRunsTableCreateCompanionBuilder,
    $$PracticeTestRunsTableUpdateCompanionBuilder,
    (PracticeTestRunRow, $$PracticeTestRunsTableReferences),
    PracticeTestRunRow,
    PrefetchHooks Function({bool profileId, bool attemptEventsRefs})>;
typedef $$AttemptEventsTableCreateCompanionBuilder = AttemptEventsCompanion
    Function({
  required String eventId,
  required String profileId,
  required String itemId,
  required String stepId,
  required String submittedBlocksJson,
  required bool isCorrect,
  Value<String?> detectedMisconceptionId,
  required int durationMs,
  Value<bool> isTutoredSession,
  required int recordedAt,
  Value<String?> testRunId,
  Value<int> rowid,
});
typedef $$AttemptEventsTableUpdateCompanionBuilder = AttemptEventsCompanion
    Function({
  Value<String> eventId,
  Value<String> profileId,
  Value<String> itemId,
  Value<String> stepId,
  Value<String> submittedBlocksJson,
  Value<bool> isCorrect,
  Value<String?> detectedMisconceptionId,
  Value<int> durationMs,
  Value<bool> isTutoredSession,
  Value<int> recordedAt,
  Value<String?> testRunId,
  Value<int> rowid,
});

final class $$AttemptEventsTableReferences extends BaseReferences<_$AppDatabase,
    $AttemptEventsTable, AttemptEventRow> {
  $$AttemptEventsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LearnerProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.attemptEvents.profileId, db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias(
      $_aliasNameGenerator(db.attemptEvents.itemId, db.items.itemId));

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<String>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items)
        .filter((f) => f.itemId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PracticeTestRunsTable _testRunIdTable(_$AppDatabase db) =>
      db.practiceTestRuns.createAlias($_aliasNameGenerator(
          db.attemptEvents.testRunId, db.practiceTestRuns.runId));

  $$PracticeTestRunsTableProcessedTableManager? get testRunId {
    final $_column = $_itemColumn<String>('test_run_id');
    if ($_column == null) return null;
    final manager =
        $$PracticeTestRunsTableTableManager($_db, $_db.practiceTestRuns)
            .filter((f) => f.runId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_testRunIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AttemptEventsTableFilterComposer
    extends Composer<_$AppDatabase, $AttemptEventsTable> {
  $$AttemptEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stepId => $composableBuilder(
      column: $table.stepId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get submittedBlocksJson => $composableBuilder(
      column: $table.submittedBlocksJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCorrect => $composableBuilder(
      column: $table.isCorrect, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get detectedMisconceptionId => $composableBuilder(
      column: $table.detectedMisconceptionId,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isTutoredSession => $composableBuilder(
      column: $table.isTutoredSession,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  $$LearnerProfilesTableFilterComposer get profileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableFilterComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PracticeTestRunsTableFilterComposer get testRunId {
    final $$PracticeTestRunsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.testRunId,
        referencedTable: $db.practiceTestRuns,
        getReferencedColumn: (t) => t.runId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTestRunsTableFilterComposer(
              $db: $db,
              $table: $db.practiceTestRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttemptEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $AttemptEventsTable> {
  $$AttemptEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventId => $composableBuilder(
      column: $table.eventId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stepId => $composableBuilder(
      column: $table.stepId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get submittedBlocksJson => $composableBuilder(
      column: $table.submittedBlocksJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCorrect => $composableBuilder(
      column: $table.isCorrect, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get detectedMisconceptionId => $composableBuilder(
      column: $table.detectedMisconceptionId,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isTutoredSession => $composableBuilder(
      column: $table.isTutoredSession,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  $$LearnerProfilesTableOrderingComposer get profileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableOrderingComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PracticeTestRunsTableOrderingComposer get testRunId {
    final $$PracticeTestRunsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.testRunId,
        referencedTable: $db.practiceTestRuns,
        getReferencedColumn: (t) => t.runId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTestRunsTableOrderingComposer(
              $db: $db,
              $table: $db.practiceTestRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttemptEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AttemptEventsTable> {
  $$AttemptEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get stepId =>
      $composableBuilder(column: $table.stepId, builder: (column) => column);

  GeneratedColumn<String> get submittedBlocksJson => $composableBuilder(
      column: $table.submittedBlocksJson, builder: (column) => column);

  GeneratedColumn<bool> get isCorrect =>
      $composableBuilder(column: $table.isCorrect, builder: (column) => column);

  GeneratedColumn<String> get detectedMisconceptionId => $composableBuilder(
      column: $table.detectedMisconceptionId, builder: (column) => column);

  GeneratedColumn<int> get durationMs => $composableBuilder(
      column: $table.durationMs, builder: (column) => column);

  GeneratedColumn<bool> get isTutoredSession => $composableBuilder(
      column: $table.isTutoredSession, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);

  $$LearnerProfilesTableAnnotationComposer get profileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$PracticeTestRunsTableAnnotationComposer get testRunId {
    final $$PracticeTestRunsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.testRunId,
        referencedTable: $db.practiceTestRuns,
        getReferencedColumn: (t) => t.runId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$PracticeTestRunsTableAnnotationComposer(
              $db: $db,
              $table: $db.practiceTestRuns,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$AttemptEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AttemptEventsTable,
    AttemptEventRow,
    $$AttemptEventsTableFilterComposer,
    $$AttemptEventsTableOrderingComposer,
    $$AttemptEventsTableAnnotationComposer,
    $$AttemptEventsTableCreateCompanionBuilder,
    $$AttemptEventsTableUpdateCompanionBuilder,
    (AttemptEventRow, $$AttemptEventsTableReferences),
    AttemptEventRow,
    PrefetchHooks Function({bool profileId, bool itemId, bool testRunId})> {
  $$AttemptEventsTableTableManager(_$AppDatabase db, $AttemptEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AttemptEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AttemptEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AttemptEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> eventId = const Value.absent(),
            Value<String> profileId = const Value.absent(),
            Value<String> itemId = const Value.absent(),
            Value<String> stepId = const Value.absent(),
            Value<String> submittedBlocksJson = const Value.absent(),
            Value<bool> isCorrect = const Value.absent(),
            Value<String?> detectedMisconceptionId = const Value.absent(),
            Value<int> durationMs = const Value.absent(),
            Value<bool> isTutoredSession = const Value.absent(),
            Value<int> recordedAt = const Value.absent(),
            Value<String?> testRunId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AttemptEventsCompanion(
            eventId: eventId,
            profileId: profileId,
            itemId: itemId,
            stepId: stepId,
            submittedBlocksJson: submittedBlocksJson,
            isCorrect: isCorrect,
            detectedMisconceptionId: detectedMisconceptionId,
            durationMs: durationMs,
            isTutoredSession: isTutoredSession,
            recordedAt: recordedAt,
            testRunId: testRunId,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String eventId,
            required String profileId,
            required String itemId,
            required String stepId,
            required String submittedBlocksJson,
            required bool isCorrect,
            Value<String?> detectedMisconceptionId = const Value.absent(),
            required int durationMs,
            Value<bool> isTutoredSession = const Value.absent(),
            required int recordedAt,
            Value<String?> testRunId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              AttemptEventsCompanion.insert(
            eventId: eventId,
            profileId: profileId,
            itemId: itemId,
            stepId: stepId,
            submittedBlocksJson: submittedBlocksJson,
            isCorrect: isCorrect,
            detectedMisconceptionId: detectedMisconceptionId,
            durationMs: durationMs,
            isTutoredSession: isTutoredSession,
            recordedAt: recordedAt,
            testRunId: testRunId,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$AttemptEventsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {profileId = false, itemId = false, testRunId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable:
                        $$AttemptEventsTableReferences._profileIdTable(db),
                    referencedColumn: $$AttemptEventsTableReferences
                        ._profileIdTable(db)
                        .profileId,
                  ) as T;
                }
                if (itemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.itemId,
                    referencedTable:
                        $$AttemptEventsTableReferences._itemIdTable(db),
                    referencedColumn:
                        $$AttemptEventsTableReferences._itemIdTable(db).itemId,
                  ) as T;
                }
                if (testRunId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.testRunId,
                    referencedTable:
                        $$AttemptEventsTableReferences._testRunIdTable(db),
                    referencedColumn: $$AttemptEventsTableReferences
                        ._testRunIdTable(db)
                        .runId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$AttemptEventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AttemptEventsTable,
    AttemptEventRow,
    $$AttemptEventsTableFilterComposer,
    $$AttemptEventsTableOrderingComposer,
    $$AttemptEventsTableAnnotationComposer,
    $$AttemptEventsTableCreateCompanionBuilder,
    $$AttemptEventsTableUpdateCompanionBuilder,
    (AttemptEventRow, $$AttemptEventsTableReferences),
    AttemptEventRow,
    PrefetchHooks Function({bool profileId, bool itemId, bool testRunId})>;
typedef $$ContentFeedbackTableCreateCompanionBuilder = ContentFeedbackCompanion
    Function({
  required String feedbackId,
  required String profileId,
  required String targetKey,
  Value<String?> itemId,
  Value<String?> conceptId,
  required FeedbackKind kind,
  Value<String?> comment,
  required int recordedAt,
  Value<int> rowid,
});
typedef $$ContentFeedbackTableUpdateCompanionBuilder = ContentFeedbackCompanion
    Function({
  Value<String> feedbackId,
  Value<String> profileId,
  Value<String> targetKey,
  Value<String?> itemId,
  Value<String?> conceptId,
  Value<FeedbackKind> kind,
  Value<String?> comment,
  Value<int> recordedAt,
  Value<int> rowid,
});

final class $$ContentFeedbackTableReferences extends BaseReferences<
    _$AppDatabase, $ContentFeedbackTable, ContentFeedbackRow> {
  $$ContentFeedbackTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LearnerProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.contentFeedback.profileId, db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias(
      $_aliasNameGenerator(db.contentFeedback.itemId, db.items.itemId));

  $$ItemsTableProcessedTableManager? get itemId {
    final $_column = $_itemColumn<String>('item_id');
    if ($_column == null) return null;
    final manager = $$ItemsTableTableManager($_db, $_db.items)
        .filter((f) => f.itemId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ConceptsTable _conceptIdTable(_$AppDatabase db) =>
      db.concepts.createAlias($_aliasNameGenerator(
          db.contentFeedback.conceptId, db.concepts.conceptId));

  $$ConceptsTableProcessedTableManager? get conceptId {
    final $_column = $_itemColumn<String>('concept_id');
    if ($_column == null) return null;
    final manager = $$ConceptsTableTableManager($_db, $_db.concepts)
        .filter((f) => f.conceptId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_conceptIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ContentFeedbackTableFilterComposer
    extends Composer<_$AppDatabase, $ContentFeedbackTable> {
  $$ContentFeedbackTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get feedbackId => $composableBuilder(
      column: $table.feedbackId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get targetKey => $composableBuilder(
      column: $table.targetKey, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<FeedbackKind, FeedbackKind, String> get kind =>
      $composableBuilder(
          column: $table.kind,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  $$LearnerProfilesTableFilterComposer get profileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableFilterComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableFilterComposer get conceptId {
    final $$ConceptsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableFilterComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ContentFeedbackTableOrderingComposer
    extends Composer<_$AppDatabase, $ContentFeedbackTable> {
  $$ContentFeedbackTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get feedbackId => $composableBuilder(
      column: $table.feedbackId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get targetKey => $composableBuilder(
      column: $table.targetKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind => $composableBuilder(
      column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get comment => $composableBuilder(
      column: $table.comment, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  $$LearnerProfilesTableOrderingComposer get profileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableOrderingComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableOrderingComposer get conceptId {
    final $$ConceptsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableOrderingComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ContentFeedbackTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContentFeedbackTable> {
  $$ContentFeedbackTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get feedbackId => $composableBuilder(
      column: $table.feedbackId, builder: (column) => column);

  GeneratedColumn<String> get targetKey =>
      $composableBuilder(column: $table.targetKey, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FeedbackKind, String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get comment =>
      $composableBuilder(column: $table.comment, builder: (column) => column);

  GeneratedColumn<int> get recordedAt => $composableBuilder(
      column: $table.recordedAt, builder: (column) => column);

  $$LearnerProfilesTableAnnotationComposer get profileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ConceptsTableAnnotationComposer get conceptId {
    final $$ConceptsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.conceptId,
        referencedTable: $db.concepts,
        getReferencedColumn: (t) => t.conceptId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ConceptsTableAnnotationComposer(
              $db: $db,
              $table: $db.concepts,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ContentFeedbackTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ContentFeedbackTable,
    ContentFeedbackRow,
    $$ContentFeedbackTableFilterComposer,
    $$ContentFeedbackTableOrderingComposer,
    $$ContentFeedbackTableAnnotationComposer,
    $$ContentFeedbackTableCreateCompanionBuilder,
    $$ContentFeedbackTableUpdateCompanionBuilder,
    (ContentFeedbackRow, $$ContentFeedbackTableReferences),
    ContentFeedbackRow,
    PrefetchHooks Function({bool profileId, bool itemId, bool conceptId})> {
  $$ContentFeedbackTableTableManager(
      _$AppDatabase db, $ContentFeedbackTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContentFeedbackTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContentFeedbackTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContentFeedbackTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> feedbackId = const Value.absent(),
            Value<String> profileId = const Value.absent(),
            Value<String> targetKey = const Value.absent(),
            Value<String?> itemId = const Value.absent(),
            Value<String?> conceptId = const Value.absent(),
            Value<FeedbackKind> kind = const Value.absent(),
            Value<String?> comment = const Value.absent(),
            Value<int> recordedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ContentFeedbackCompanion(
            feedbackId: feedbackId,
            profileId: profileId,
            targetKey: targetKey,
            itemId: itemId,
            conceptId: conceptId,
            kind: kind,
            comment: comment,
            recordedAt: recordedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String feedbackId,
            required String profileId,
            required String targetKey,
            Value<String?> itemId = const Value.absent(),
            Value<String?> conceptId = const Value.absent(),
            required FeedbackKind kind,
            Value<String?> comment = const Value.absent(),
            required int recordedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ContentFeedbackCompanion.insert(
            feedbackId: feedbackId,
            profileId: profileId,
            targetKey: targetKey,
            itemId: itemId,
            conceptId: conceptId,
            kind: kind,
            comment: comment,
            recordedAt: recordedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ContentFeedbackTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {profileId = false, itemId = false, conceptId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable:
                        $$ContentFeedbackTableReferences._profileIdTable(db),
                    referencedColumn: $$ContentFeedbackTableReferences
                        ._profileIdTable(db)
                        .profileId,
                  ) as T;
                }
                if (itemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.itemId,
                    referencedTable:
                        $$ContentFeedbackTableReferences._itemIdTable(db),
                    referencedColumn: $$ContentFeedbackTableReferences
                        ._itemIdTable(db)
                        .itemId,
                  ) as T;
                }
                if (conceptId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.conceptId,
                    referencedTable:
                        $$ContentFeedbackTableReferences._conceptIdTable(db),
                    referencedColumn: $$ContentFeedbackTableReferences
                        ._conceptIdTable(db)
                        .conceptId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ContentFeedbackTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ContentFeedbackTable,
    ContentFeedbackRow,
    $$ContentFeedbackTableFilterComposer,
    $$ContentFeedbackTableOrderingComposer,
    $$ContentFeedbackTableAnnotationComposer,
    $$ContentFeedbackTableCreateCompanionBuilder,
    $$ContentFeedbackTableUpdateCompanionBuilder,
    (ContentFeedbackRow, $$ContentFeedbackTableReferences),
    ContentFeedbackRow,
    PrefetchHooks Function({bool profileId, bool itemId, bool conceptId})>;
typedef $$ActiveSessionSnapshotsTableCreateCompanionBuilder
    = ActiveSessionSnapshotsCompanion Function({
  required String profileId,
  required String itemId,
  Value<int> currentStepIndex,
  required String serializedStateJson,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$ActiveSessionSnapshotsTableUpdateCompanionBuilder
    = ActiveSessionSnapshotsCompanion Function({
  Value<String> profileId,
  Value<String> itemId,
  Value<int> currentStepIndex,
  Value<String> serializedStateJson,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$ActiveSessionSnapshotsTableReferences extends BaseReferences<
    _$AppDatabase, $ActiveSessionSnapshotsTable, ActiveSessionSnapshotRow> {
  $$ActiveSessionSnapshotsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LearnerProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.activeSessionSnapshots.profileId, db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias(
      $_aliasNameGenerator(db.activeSessionSnapshots.itemId, db.items.itemId));

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<String>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items)
        .filter((f) => f.itemId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ActiveSessionSnapshotsTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveSessionSnapshotsTable> {
  $$ActiveSessionSnapshotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get currentStepIndex => $composableBuilder(
      column: $table.currentStepIndex,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get serializedStateJson => $composableBuilder(
      column: $table.serializedStateJson,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$LearnerProfilesTableFilterComposer get profileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableFilterComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ActiveSessionSnapshotsTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveSessionSnapshotsTable> {
  $$ActiveSessionSnapshotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get currentStepIndex => $composableBuilder(
      column: $table.currentStepIndex,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get serializedStateJson => $composableBuilder(
      column: $table.serializedStateJson,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$LearnerProfilesTableOrderingComposer get profileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableOrderingComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ActiveSessionSnapshotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveSessionSnapshotsTable> {
  $$ActiveSessionSnapshotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get currentStepIndex => $composableBuilder(
      column: $table.currentStepIndex, builder: (column) => column);

  GeneratedColumn<String> get serializedStateJson => $composableBuilder(
      column: $table.serializedStateJson, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$LearnerProfilesTableAnnotationComposer get profileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.profileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.itemId,
        referencedTable: $db.items,
        getReferencedColumn: (t) => t.itemId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ItemsTableAnnotationComposer(
              $db: $db,
              $table: $db.items,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ActiveSessionSnapshotsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ActiveSessionSnapshotsTable,
    ActiveSessionSnapshotRow,
    $$ActiveSessionSnapshotsTableFilterComposer,
    $$ActiveSessionSnapshotsTableOrderingComposer,
    $$ActiveSessionSnapshotsTableAnnotationComposer,
    $$ActiveSessionSnapshotsTableCreateCompanionBuilder,
    $$ActiveSessionSnapshotsTableUpdateCompanionBuilder,
    (ActiveSessionSnapshotRow, $$ActiveSessionSnapshotsTableReferences),
    ActiveSessionSnapshotRow,
    PrefetchHooks Function({bool profileId, bool itemId})> {
  $$ActiveSessionSnapshotsTableTableManager(
      _$AppDatabase db, $ActiveSessionSnapshotsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveSessionSnapshotsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveSessionSnapshotsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ActiveSessionSnapshotsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> profileId = const Value.absent(),
            Value<String> itemId = const Value.absent(),
            Value<int> currentStepIndex = const Value.absent(),
            Value<String> serializedStateJson = const Value.absent(),
            Value<int> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ActiveSessionSnapshotsCompanion(
            profileId: profileId,
            itemId: itemId,
            currentStepIndex: currentStepIndex,
            serializedStateJson: serializedStateJson,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String profileId,
            required String itemId,
            Value<int> currentStepIndex = const Value.absent(),
            required String serializedStateJson,
            required int updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ActiveSessionSnapshotsCompanion.insert(
            profileId: profileId,
            itemId: itemId,
            currentStepIndex: currentStepIndex,
            serializedStateJson: serializedStateJson,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ActiveSessionSnapshotsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({profileId = false, itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (profileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.profileId,
                    referencedTable: $$ActiveSessionSnapshotsTableReferences
                        ._profileIdTable(db),
                    referencedColumn: $$ActiveSessionSnapshotsTableReferences
                        ._profileIdTable(db)
                        .profileId,
                  ) as T;
                }
                if (itemId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.itemId,
                    referencedTable: $$ActiveSessionSnapshotsTableReferences
                        ._itemIdTable(db),
                    referencedColumn: $$ActiveSessionSnapshotsTableReferences
                        ._itemIdTable(db)
                        .itemId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ActiveSessionSnapshotsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ActiveSessionSnapshotsTable,
        ActiveSessionSnapshotRow,
        $$ActiveSessionSnapshotsTableFilterComposer,
        $$ActiveSessionSnapshotsTableOrderingComposer,
        $$ActiveSessionSnapshotsTableAnnotationComposer,
        $$ActiveSessionSnapshotsTableCreateCompanionBuilder,
        $$ActiveSessionSnapshotsTableUpdateCompanionBuilder,
        (ActiveSessionSnapshotRow, $$ActiveSessionSnapshotsTableReferences),
        ActiveSessionSnapshotRow,
        PrefetchHooks Function({bool profileId, bool itemId})>;
typedef $$KudosTableCreateCompanionBuilder = KudosCompanion Function({
  required String kudosId,
  required String fromProfileId,
  required String toProfileId,
  required KudosMessage message,
  required int sentAt,
  Value<int?> seenAt,
  Value<int> rowid,
});
typedef $$KudosTableUpdateCompanionBuilder = KudosCompanion Function({
  Value<String> kudosId,
  Value<String> fromProfileId,
  Value<String> toProfileId,
  Value<KudosMessage> message,
  Value<int> sentAt,
  Value<int?> seenAt,
  Value<int> rowid,
});

final class $$KudosTableReferences
    extends BaseReferences<_$AppDatabase, $KudosTable, KudosRow> {
  $$KudosTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $LearnerProfilesTable _fromProfileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.kudos.fromProfileId, db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get fromProfileId {
    final $_column = $_itemColumn<String>('from_profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_fromProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static $LearnerProfilesTable _toProfileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.kudos.toProfileId, db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get toProfileId {
    final $_column = $_itemColumn<String>('to_profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_toProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$KudosTableFilterComposer extends Composer<_$AppDatabase, $KudosTable> {
  $$KudosTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kudosId => $composableBuilder(
      column: $table.kudosId, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<KudosMessage, KudosMessage, String>
      get message => $composableBuilder(
          column: $table.message,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get sentAt => $composableBuilder(
      column: $table.sentAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get seenAt => $composableBuilder(
      column: $table.seenAt, builder: (column) => ColumnFilters(column));

  $$LearnerProfilesTableFilterComposer get fromProfileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fromProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LearnerProfilesTableFilterComposer get toProfileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.toProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KudosTableOrderingComposer
    extends Composer<_$AppDatabase, $KudosTable> {
  $$KudosTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kudosId => $composableBuilder(
      column: $table.kudosId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get message => $composableBuilder(
      column: $table.message, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sentAt => $composableBuilder(
      column: $table.sentAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get seenAt => $composableBuilder(
      column: $table.seenAt, builder: (column) => ColumnOrderings(column));

  $$LearnerProfilesTableOrderingComposer get fromProfileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fromProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LearnerProfilesTableOrderingComposer get toProfileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.toProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KudosTableAnnotationComposer
    extends Composer<_$AppDatabase, $KudosTable> {
  $$KudosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kudosId =>
      $composableBuilder(column: $table.kudosId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<KudosMessage, String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumn<int> get sentAt =>
      $composableBuilder(column: $table.sentAt, builder: (column) => column);

  GeneratedColumn<int> get seenAt =>
      $composableBuilder(column: $table.seenAt, builder: (column) => column);

  $$LearnerProfilesTableAnnotationComposer get fromProfileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.fromProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  $$LearnerProfilesTableAnnotationComposer get toProfileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.toProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$KudosTableTableManager extends RootTableManager<
    _$AppDatabase,
    $KudosTable,
    KudosRow,
    $$KudosTableFilterComposer,
    $$KudosTableOrderingComposer,
    $$KudosTableAnnotationComposer,
    $$KudosTableCreateCompanionBuilder,
    $$KudosTableUpdateCompanionBuilder,
    (KudosRow, $$KudosTableReferences),
    KudosRow,
    PrefetchHooks Function({bool fromProfileId, bool toProfileId})> {
  $$KudosTableTableManager(_$AppDatabase db, $KudosTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KudosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KudosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KudosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> kudosId = const Value.absent(),
            Value<String> fromProfileId = const Value.absent(),
            Value<String> toProfileId = const Value.absent(),
            Value<KudosMessage> message = const Value.absent(),
            Value<int> sentAt = const Value.absent(),
            Value<int?> seenAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KudosCompanion(
            kudosId: kudosId,
            fromProfileId: fromProfileId,
            toProfileId: toProfileId,
            message: message,
            sentAt: sentAt,
            seenAt: seenAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String kudosId,
            required String fromProfileId,
            required String toProfileId,
            required KudosMessage message,
            required int sentAt,
            Value<int?> seenAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              KudosCompanion.insert(
            kudosId: kudosId,
            fromProfileId: fromProfileId,
            toProfileId: toProfileId,
            message: message,
            sentAt: sentAt,
            seenAt: seenAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$KudosTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: (
              {fromProfileId = false, toProfileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (fromProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.fromProfileId,
                    referencedTable:
                        $$KudosTableReferences._fromProfileIdTable(db),
                    referencedColumn: $$KudosTableReferences
                        ._fromProfileIdTable(db)
                        .profileId,
                  ) as T;
                }
                if (toProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.toProfileId,
                    referencedTable:
                        $$KudosTableReferences._toProfileIdTable(db),
                    referencedColumn:
                        $$KudosTableReferences._toProfileIdTable(db).profileId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$KudosTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $KudosTable,
    KudosRow,
    $$KudosTableFilterComposer,
    $$KudosTableOrderingComposer,
    $$KudosTableAnnotationComposer,
    $$KudosTableCreateCompanionBuilder,
    $$KudosTableUpdateCompanionBuilder,
    (KudosRow, $$KudosTableReferences),
    KudosRow,
    PrefetchHooks Function({bool fromProfileId, bool toProfileId})>;
typedef $$AppSettingsTableCreateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  required UsageMode usageMode,
  required int createdAt,
});
typedef $$AppSettingsTableUpdateCompanionBuilder = AppSettingsCompanion
    Function({
  Value<int> id,
  Value<UsageMode> usageMode,
  Value<int> createdAt,
});

class $$AppSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<UsageMode, UsageMode, String> get usageMode =>
      $composableBuilder(
          column: $table.usageMode,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get usageMode => $composableBuilder(
      column: $table.usageMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<UsageMode, String> get usageMode =>
      $composableBuilder(column: $table.usageMode, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSettingsRow,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (
      AppSettingsRow,
      BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingsRow>
    ),
    AppSettingsRow,
    PrefetchHooks Function()> {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<UsageMode> usageMode = const Value.absent(),
            Value<int> createdAt = const Value.absent(),
          }) =>
              AppSettingsCompanion(
            id: id,
            usageMode: usageMode,
            createdAt: createdAt,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required UsageMode usageMode,
            required int createdAt,
          }) =>
              AppSettingsCompanion.insert(
            id: id,
            usageMode: usageMode,
            createdAt: createdAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$AppSettingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $AppSettingsTable,
    AppSettingsRow,
    $$AppSettingsTableFilterComposer,
    $$AppSettingsTableOrderingComposer,
    $$AppSettingsTableAnnotationComposer,
    $$AppSettingsTableCreateCompanionBuilder,
    $$AppSettingsTableUpdateCompanionBuilder,
    (
      AppSettingsRow,
      BaseReferences<_$AppDatabase, $AppSettingsTable, AppSettingsRow>
    ),
    AppSettingsRow,
    PrefetchHooks Function()>;
typedef $$ClassProgressImportsTableCreateCompanionBuilder
    = ClassProgressImportsCompanion Function({
  required String importId,
  required String tutorProfileId,
  required String learnerKey,
  required String displayName,
  required String avatarId,
  required AgeBand ageBand,
  required String summaryJson,
  required int exportedAt,
  required int importedAt,
  Value<int> rowid,
});
typedef $$ClassProgressImportsTableUpdateCompanionBuilder
    = ClassProgressImportsCompanion Function({
  Value<String> importId,
  Value<String> tutorProfileId,
  Value<String> learnerKey,
  Value<String> displayName,
  Value<String> avatarId,
  Value<AgeBand> ageBand,
  Value<String> summaryJson,
  Value<int> exportedAt,
  Value<int> importedAt,
  Value<int> rowid,
});

final class $$ClassProgressImportsTableReferences extends BaseReferences<
    _$AppDatabase, $ClassProgressImportsTable, ClassProgressImportRow> {
  $$ClassProgressImportsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LearnerProfilesTable _tutorProfileIdTable(_$AppDatabase db) =>
      db.learnerProfiles.createAlias($_aliasNameGenerator(
          db.classProgressImports.tutorProfileId,
          db.learnerProfiles.profileId));

  $$LearnerProfilesTableProcessedTableManager get tutorProfileId {
    final $_column = $_itemColumn<String>('tutor_profile_id')!;

    final manager =
        $$LearnerProfilesTableTableManager($_db, $_db.learnerProfiles)
            .filter((f) => f.profileId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_tutorProfileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ClassProgressImportsTableFilterComposer
    extends Composer<_$AppDatabase, $ClassProgressImportsTable> {
  $$ClassProgressImportsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get importId => $composableBuilder(
      column: $table.importId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get learnerKey => $composableBuilder(
      column: $table.learnerKey, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get avatarId => $composableBuilder(
      column: $table.avatarId, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<AgeBand, AgeBand, String> get ageBand =>
      $composableBuilder(
          column: $table.ageBand,
          builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get summaryJson => $composableBuilder(
      column: $table.summaryJson, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get exportedAt => $composableBuilder(
      column: $table.exportedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get importedAt => $composableBuilder(
      column: $table.importedAt, builder: (column) => ColumnFilters(column));

  $$LearnerProfilesTableFilterComposer get tutorProfileId {
    final $$LearnerProfilesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tutorProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableFilterComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClassProgressImportsTableOrderingComposer
    extends Composer<_$AppDatabase, $ClassProgressImportsTable> {
  $$ClassProgressImportsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get importId => $composableBuilder(
      column: $table.importId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get learnerKey => $composableBuilder(
      column: $table.learnerKey, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get avatarId => $composableBuilder(
      column: $table.avatarId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get ageBand => $composableBuilder(
      column: $table.ageBand, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get summaryJson => $composableBuilder(
      column: $table.summaryJson, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get exportedAt => $composableBuilder(
      column: $table.exportedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get importedAt => $composableBuilder(
      column: $table.importedAt, builder: (column) => ColumnOrderings(column));

  $$LearnerProfilesTableOrderingComposer get tutorProfileId {
    final $$LearnerProfilesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tutorProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableOrderingComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClassProgressImportsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ClassProgressImportsTable> {
  $$ClassProgressImportsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get importId =>
      $composableBuilder(column: $table.importId, builder: (column) => column);

  GeneratedColumn<String> get learnerKey => $composableBuilder(
      column: $table.learnerKey, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
      column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get avatarId =>
      $composableBuilder(column: $table.avatarId, builder: (column) => column);

  GeneratedColumnWithTypeConverter<AgeBand, String> get ageBand =>
      $composableBuilder(column: $table.ageBand, builder: (column) => column);

  GeneratedColumn<String> get summaryJson => $composableBuilder(
      column: $table.summaryJson, builder: (column) => column);

  GeneratedColumn<int> get exportedAt => $composableBuilder(
      column: $table.exportedAt, builder: (column) => column);

  GeneratedColumn<int> get importedAt => $composableBuilder(
      column: $table.importedAt, builder: (column) => column);

  $$LearnerProfilesTableAnnotationComposer get tutorProfileId {
    final $$LearnerProfilesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.tutorProfileId,
        referencedTable: $db.learnerProfiles,
        getReferencedColumn: (t) => t.profileId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LearnerProfilesTableAnnotationComposer(
              $db: $db,
              $table: $db.learnerProfiles,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ClassProgressImportsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ClassProgressImportsTable,
    ClassProgressImportRow,
    $$ClassProgressImportsTableFilterComposer,
    $$ClassProgressImportsTableOrderingComposer,
    $$ClassProgressImportsTableAnnotationComposer,
    $$ClassProgressImportsTableCreateCompanionBuilder,
    $$ClassProgressImportsTableUpdateCompanionBuilder,
    (ClassProgressImportRow, $$ClassProgressImportsTableReferences),
    ClassProgressImportRow,
    PrefetchHooks Function({bool tutorProfileId})> {
  $$ClassProgressImportsTableTableManager(
      _$AppDatabase db, $ClassProgressImportsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ClassProgressImportsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ClassProgressImportsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ClassProgressImportsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> importId = const Value.absent(),
            Value<String> tutorProfileId = const Value.absent(),
            Value<String> learnerKey = const Value.absent(),
            Value<String> displayName = const Value.absent(),
            Value<String> avatarId = const Value.absent(),
            Value<AgeBand> ageBand = const Value.absent(),
            Value<String> summaryJson = const Value.absent(),
            Value<int> exportedAt = const Value.absent(),
            Value<int> importedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ClassProgressImportsCompanion(
            importId: importId,
            tutorProfileId: tutorProfileId,
            learnerKey: learnerKey,
            displayName: displayName,
            avatarId: avatarId,
            ageBand: ageBand,
            summaryJson: summaryJson,
            exportedAt: exportedAt,
            importedAt: importedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String importId,
            required String tutorProfileId,
            required String learnerKey,
            required String displayName,
            required String avatarId,
            required AgeBand ageBand,
            required String summaryJson,
            required int exportedAt,
            required int importedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ClassProgressImportsCompanion.insert(
            importId: importId,
            tutorProfileId: tutorProfileId,
            learnerKey: learnerKey,
            displayName: displayName,
            avatarId: avatarId,
            ageBand: ageBand,
            summaryJson: summaryJson,
            exportedAt: exportedAt,
            importedAt: importedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ClassProgressImportsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({tutorProfileId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (tutorProfileId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.tutorProfileId,
                    referencedTable: $$ClassProgressImportsTableReferences
                        ._tutorProfileIdTable(db),
                    referencedColumn: $$ClassProgressImportsTableReferences
                        ._tutorProfileIdTable(db)
                        .profileId,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ClassProgressImportsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $ClassProgressImportsTable,
        ClassProgressImportRow,
        $$ClassProgressImportsTableFilterComposer,
        $$ClassProgressImportsTableOrderingComposer,
        $$ClassProgressImportsTableAnnotationComposer,
        $$ClassProgressImportsTableCreateCompanionBuilder,
        $$ClassProgressImportsTableUpdateCompanionBuilder,
        (ClassProgressImportRow, $$ClassProgressImportsTableReferences),
        ClassProgressImportRow,
        PrefetchHooks Function({bool tutorProfileId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ParentSettingsTableTableManager get parentSettings =>
      $$ParentSettingsTableTableManager(_db, _db.parentSettings);
  $$LearnerProfilesTableTableManager get learnerProfiles =>
      $$LearnerProfilesTableTableManager(_db, _db.learnerProfiles);
  $$ConceptsTableTableManager get concepts =>
      $$ConceptsTableTableManager(_db, _db.concepts);
  $$TrackConceptsTableTableManager get trackConcepts =>
      $$TrackConceptsTableTableManager(_db, _db.trackConcepts);
  $$ConceptDependenciesTableTableManager get conceptDependencies =>
      $$ConceptDependenciesTableTableManager(_db, _db.conceptDependencies);
  $$ItemsTableTableManager get items =>
      $$ItemsTableTableManager(_db, _db.items);
  $$ItemStepsTableTableManager get itemSteps =>
      $$ItemStepsTableTableManager(_db, _db.itemSteps);
  $$MisconceptionsTableTableManager get misconceptions =>
      $$MisconceptionsTableTableManager(_db, _db.misconceptions);
  $$GlossaryTermsTableTableManager get glossaryTerms =>
      $$GlossaryTermsTableTableManager(_db, _db.glossaryTerms);
  $$ReviewStatesTableTableManager get reviewStates =>
      $$ReviewStatesTableTableManager(_db, _db.reviewStates);
  $$PracticeTestRunsTableTableManager get practiceTestRuns =>
      $$PracticeTestRunsTableTableManager(_db, _db.practiceTestRuns);
  $$AttemptEventsTableTableManager get attemptEvents =>
      $$AttemptEventsTableTableManager(_db, _db.attemptEvents);
  $$ContentFeedbackTableTableManager get contentFeedback =>
      $$ContentFeedbackTableTableManager(_db, _db.contentFeedback);
  $$ActiveSessionSnapshotsTableTableManager get activeSessionSnapshots =>
      $$ActiveSessionSnapshotsTableTableManager(
          _db, _db.activeSessionSnapshots);
  $$KudosTableTableManager get kudos =>
      $$KudosTableTableManager(_db, _db.kudos);
  $$AppSettingsTableTableManager get appSettings =>
      $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$ClassProgressImportsTableTableManager get classProgressImports =>
      $$ClassProgressImportsTableTableManager(_db, _db.classProgressImports);
}
