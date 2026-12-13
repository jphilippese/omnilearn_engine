// Généré le 13 déc. 2026 à partir du commit 7ffecd9 (schéma 4) : ne pas
// modifier à la main. Sert à tester la migration v4 → v5.

/// `CREATE TABLE` exacts, au schéma 4, des tables modifiées par le schéma 5.
const schemaV4Tables = <String, String>{
  'learner_profiles':
      'CREATE TABLE "learner_profiles" ("profile_id" TEXT NOT NULL, "display_name" TEXT NOT NULL CHECK(LENGTH(TRIM("display_name")) > 0), "avatar_id" TEXT NOT NULL, "age_band" TEXT NOT NULL CHECK("age_band" IN (\'EARLY_3_5\', \'PRIMARY_6_10\', \'MIDDLE_11_14\', \'HIGH_15_18\', \'ADULT\')), "role" TEXT NOT NULL CHECK("role" IN (\'LEARNER\', \'TUTOR\', \'EARLY\')), "learning_locale" TEXT NOT NULL CHECK("learning_locale" IN (\'en\', \'fr\', \'es\')), "decimal_separator" TEXT NOT NULL CHECK("decimal_separator" IN (\'.\', \',\')), "interests_json" TEXT NOT NULL DEFAULT \'[]\', "goals_text" TEXT NULL, "daily_limit_minutes" INTEGER NOT NULL DEFAULT 15 CHECK("daily_limit_minutes" BETWEEN 1 AND 120), "tts_enabled" INTEGER NOT NULL DEFAULT 1 CHECK ("tts_enabled" IN (0, 1)), "tutored_profile_ids_json" TEXT NOT NULL DEFAULT \'[]\', "created_at" INTEGER NOT NULL, "assigned_concept_ids_json" TEXT NOT NULL DEFAULT \'[]\', "weekly_class_goal" INTEGER NULL CHECK("weekly_class_goal" BETWEEN 1 AND 500), PRIMARY KEY ("profile_id"), CHECK (role <> \'EARLY\' OR daily_limit_minutes <= 10))',
  'concepts':
      'CREATE TABLE "concepts" ("concept_id" TEXT NOT NULL, "sequence_order" INTEGER NOT NULL UNIQUE, "grade_band" TEXT NOT NULL, "name_i18n_json" TEXT NOT NULL, "key_idea_i18n_json" TEXT NULL, "worked_example_i18n_json" TEXT NULL, "common_pitfall_i18n_json" TEXT NULL, "lesson_review_status" TEXT NOT NULL DEFAULT \'draft\' CHECK("lesson_review_status" IN (\'draft\', \'signed\')), PRIMARY KEY ("concept_id"))',
  'items':
      'CREATE TABLE "items" ("item_id" TEXT NOT NULL, "concept_id" TEXT NOT NULL REFERENCES concepts (concept_id) ON DELETE CASCADE, "template" TEXT NOT NULL CHECK("template" IN (\'FRACTION_MODEL\', \'STEP_SOLVER\', \'DIMENSIONAL_ANALYSIS_BUILDER\', \'FORMULA_REBUILDER\', \'DYNAMIC_BALANCER\')), "item_purpose" TEXT NOT NULL CHECK("item_purpose" IN (\'PLACEMENT\', \'PRE_TEST\', \'PRACTICE\', \'POST_TEST\', \'J_PLUS_7\')), "prompt_i18n_json" TEXT NOT NULL, "glossary_ids_json" TEXT NOT NULL DEFAULT \'[]\', "params_json" TEXT NOT NULL DEFAULT \'{}\', "answer_json" TEXT NOT NULL, "license_type" TEXT NOT NULL CHECK("license_type" IN (\'INTERNAL_ORIGINAL\', \'PUBLIC_DOMAIN\', \'CC_BY_4_0\', \'CC_BY_NC\')), "source_reference" TEXT NOT NULL, "review_status" TEXT NOT NULL DEFAULT \'draft\' CHECK("review_status" IN (\'draft\', \'signed\')), PRIMARY KEY ("item_id"))',
  'attempt_events':
      'CREATE TABLE "attempt_events" ("event_id" TEXT NOT NULL, "profile_id" TEXT NOT NULL REFERENCES learner_profiles (profile_id) ON DELETE CASCADE, "item_id" TEXT NOT NULL REFERENCES items (item_id) ON DELETE CASCADE, "step_id" TEXT NOT NULL, "submitted_blocks_json" TEXT NOT NULL, "is_correct" INTEGER NOT NULL CHECK ("is_correct" IN (0, 1)), "detected_misconception_id" TEXT NULL, "duration_ms" INTEGER NOT NULL CHECK("duration_ms" >= 0), "is_tutored_session" INTEGER NOT NULL DEFAULT 0 CHECK ("is_tutored_session" IN (0, 1)), "recorded_at" INTEGER NOT NULL, PRIMARY KEY ("event_id"))',
};

/// Index du schéma 4 portés par ces tables.
const schemaV4Indexes = <String>[
  'CREATE INDEX idx_items_concept ON items (concept_id)',
  'CREATE INDEX idx_attempts_profile_time ON attempt_events (profile_id, recorded_at)',
];
