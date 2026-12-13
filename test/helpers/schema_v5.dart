// Généré le 13 déc. 2026 à partir du commit d45fdbb (schéma 5) : ne pas
// modifier à la main. Sert à tester la migration v5 → v6.

/// `CREATE TABLE` exacts, au schéma 5, des tables reconstruites par le
/// schéma 6.
const schemaV5Tables = <String, String>{
  'concepts':
      'CREATE TABLE "concepts" ("concept_id" TEXT NOT NULL, "sequence_order" INTEGER NOT NULL UNIQUE, "grade_band" TEXT NOT NULL, "name_i18n_json" TEXT NOT NULL, "key_idea_i18n_json" TEXT NULL, "worked_example_i18n_json" TEXT NULL, "common_pitfall_i18n_json" TEXT NULL, "lesson_review_status" TEXT NOT NULL DEFAULT \'draft\' CHECK("lesson_review_status" IN (\'draft\', \'signed\')), "exclusive_track" TEXT NULL CHECK("exclusive_track" IN (\'ASVAB\', \'AFCT\')), PRIMARY KEY ("concept_id"))',
  'items':
      'CREATE TABLE "items" ("item_id" TEXT NOT NULL, "concept_id" TEXT NOT NULL REFERENCES concepts (concept_id) ON DELETE CASCADE, "template" TEXT NOT NULL CHECK("template" IN (\'FRACTION_MODEL\', \'STEP_SOLVER\', \'DIMENSIONAL_ANALYSIS_BUILDER\', \'FORMULA_REBUILDER\', \'DYNAMIC_BALANCER\', \'NUMERIC_RESPONSE\')), "item_purpose" TEXT NOT NULL CHECK("item_purpose" IN (\'PLACEMENT\', \'PRE_TEST\', \'PRACTICE\', \'POST_TEST\', \'J_PLUS_7\', \'MOCK_TEST\')), "prompt_i18n_json" TEXT NOT NULL, "glossary_ids_json" TEXT NOT NULL DEFAULT \'[]\', "params_json" TEXT NOT NULL DEFAULT \'{}\', "answer_json" TEXT NOT NULL, "license_type" TEXT NOT NULL CHECK("license_type" IN (\'INTERNAL_ORIGINAL\', \'PUBLIC_DOMAIN\', \'CC_BY_4_0\')), "source_reference" TEXT NOT NULL, "review_status" TEXT NOT NULL DEFAULT \'draft\' CHECK("review_status" IN (\'draft\', \'signed\')), PRIMARY KEY ("item_id"))',
};

/// Index du schéma 5 portés par ces tables.
const schemaV5Indexes = <String>[
  'CREATE INDEX idx_items_concept ON items (concept_id)',
];
