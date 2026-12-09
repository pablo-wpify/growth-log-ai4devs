# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_09_120000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "assignments", force: :cascade do |t|
    t.bigint "leader_id", null: false
    t.bigint "person_id", null: false
    t.datetime "started_at", null: false
    t.datetime "ended_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "assigned_by_id"
    t.index ["assigned_by_id"], name: "index_assignments_on_assigned_by_id"
    t.index ["leader_id", "person_id"], name: "index_assignments_one_active_per_pair", unique: true, where: "(ended_at IS NULL)"
    t.index ["leader_id"], name: "index_assignments_on_leader_id"
    t.index ["person_id"], name: "index_assignments_on_person_id"
    t.check_constraint "ended_at IS NULL OR ended_at >= started_at", name: "assignments_end_not_before_start"
  end

  create_table "demo_data_records", force: :cascade do |t|
    t.string "key", null: false
    t.bigint "user_id"
    t.bigint "person_id"
    t.bigint "assignment_id"
    t.bigint "feedback_entry_id"
    t.datetime "created_at", null: false
    t.index ["assignment_id"], name: "index_demo_data_records_on_assignment_id", unique: true
    t.index ["feedback_entry_id"], name: "index_demo_data_records_on_feedback_entry_id", unique: true
    t.index ["key"], name: "index_demo_data_records_on_key", unique: true
    t.index ["person_id"], name: "index_demo_data_records_on_person_id", unique: true
    t.index ["user_id"], name: "index_demo_data_records_on_user_id", unique: true
    t.check_constraint "num_nonnulls(user_id, person_id, assignment_id, feedback_entry_id) = 1", name: "demo_data_records_exactly_one_reference"
    t.check_constraint "user_id IS NOT NULL AND key::text ~~ 'demo:account:%'::text OR person_id IS NOT NULL AND key::text ~~ 'demo:person:%'::text OR assignment_id IS NOT NULL AND key::text ~~ 'demo:assignment:%'::text OR feedback_entry_id IS NOT NULL AND key::text ~~ 'demo:entry:%'::text", name: "demo_data_records_key_matches_reference"
  end

  create_table "feedback_entries", force: :cascade do |t|
    t.bigint "author_id", null: false
    t.bigint "person_id", null: false
    t.string "status", default: "draft", null: false
    t.date "occurred_on", null: false
    t.text "context", null: false
    t.string "signal"
    t.string "dimension"
    t.text "evidence"
    t.text "impact"
    t.integer "confidence"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_feedback_entries_on_author_id"
    t.index ["person_id", "author_id"], name: "index_feedback_entries_on_person_id_and_author_id"
    t.check_constraint "btrim(context) <> ''::text", name: "feedback_entries_context_present"
    t.check_constraint "confidence IS NULL OR confidence >= 1 AND confidence <= 5", name: "feedback_entries_confidence_range"
    t.check_constraint "dimension IS NULL OR (dimension::text = ANY (ARRAY['delivery'::character varying, 'technical_quality'::character varying, 'teamwork'::character varying, 'communication'::character varying, 'initiative'::character varying]::text[]))", name: "feedback_entries_dimension_allowed"
    t.check_constraint "signal IS NULL OR (signal::text = ANY (ARRAY['positive'::character varying, 'improvement'::character varying, 'neutral'::character varying]::text[]))", name: "feedback_entries_signal_allowed"
    t.check_constraint "status::text <> 'ready'::text OR signal IS NOT NULL AND dimension IS NOT NULL", name: "feedback_entries_ready_complete"
    t.check_constraint "status::text = ANY (ARRAY['draft'::character varying, 'ready'::character varying]::text[])", name: "feedback_entries_status_allowed"
  end

  create_table "feedback_entry_shares", force: :cascade do |t|
    t.bigint "feedback_entry_id", null: false
    t.bigint "recipient_id", null: false
    t.bigint "assignment_id", null: false
    t.bigint "shared_by_id", null: false
    t.datetime "revoked_at"
    t.bigint "revoked_by_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.text "revocation_reason"
    t.index ["assignment_id"], name: "index_feedback_entry_shares_on_assignment_id"
    t.index ["feedback_entry_id", "assignment_id"], name: "index_feedback_entry_shares_one_open_per_assignment", unique: true, where: "(revoked_at IS NULL)"
    t.index ["feedback_entry_id"], name: "index_feedback_entry_shares_on_feedback_entry_id"
    t.index ["recipient_id"], name: "index_feedback_entry_shares_on_recipient_id"
    t.index ["revoked_by_id"], name: "index_feedback_entry_shares_on_revoked_by_id"
    t.index ["shared_by_id"], name: "index_feedback_entry_shares_on_shared_by_id"
    t.check_constraint "(revoked_at IS NULL) = (revoked_by_id IS NULL)", name: "feedback_entry_shares_revocation_complete"
    t.check_constraint "recipient_id <> shared_by_id", name: "feedback_entry_shares_recipient_not_author"
    t.check_constraint "revocation_reason IS NULL OR revoked_at IS NOT NULL AND btrim(revocation_reason) <> ''::text", name: "feedback_entry_shares_revocation_reason_present"
  end

  create_table "invitation_domain_periods", force: :cascade do |t|
    t.string "domain", null: false
    t.datetime "allowed_from", null: false
    t.datetime "allowed_until"
    t.index ["domain"], name: "index_invitation_domain_periods_one_open_per_domain", unique: true, where: "(allowed_until IS NULL)"
    t.check_constraint "allowed_until IS NULL OR allowed_until >= allowed_from", name: "invitation_domain_periods_until_not_before_from"
  end

  create_table "invitations", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "invited_by_id", null: false
    t.string "token_digest", null: false
    t.string "email_domain", null: false
    t.datetime "expires_at", null: false
    t.datetime "used_at"
    t.datetime "revoked_at"
    t.string "revocation_reason"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_domain", "revoked_at"], name: "index_invitations_on_email_domain_and_revoked_at"
    t.index ["invited_by_id"], name: "index_invitations_on_invited_by_id"
    t.index ["token_digest"], name: "index_invitations_on_token_digest", unique: true
    t.index ["user_id"], name: "index_invitations_on_user_id"
    t.index ["user_id"], name: "index_invitations_one_pending_per_user", unique: true, where: "((used_at IS NULL) AND (revoked_at IS NULL))"
    t.check_constraint "(revoked_at IS NULL) = (revocation_reason IS NULL)", name: "invitations_revocation_with_reason"
    t.check_constraint "NOT (used_at IS NOT NULL AND revoked_at IS NOT NULL)", name: "invitations_used_or_revoked"
    t.check_constraint "revocation_reason IS NULL OR (revocation_reason::text = ANY (ARRAY['reenviada'::character varying, 'correo_corregido'::character varying, 'envio_fallido'::character varying, 'dominio_retirado'::character varying]::text[]))", name: "invitations_revocation_reason_allowed"
  end

  create_table "login_attempt_counters", primary_key: "key", id: :string, force: :cascade do |t|
    t.integer "count", null: false
    t.datetime "expires_at", null: false
    t.index ["expires_at"], name: "index_login_attempt_counters_on_expires_at"
  end

  create_table "people", force: :cascade do |t|
    t.string "name", null: false
    t.string "role"
    t.string "team"
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "sample_data_records", force: :cascade do |t|
    t.string "key", null: false
    t.bigint "user_id"
    t.bigint "person_id"
    t.bigint "assignment_id"
    t.datetime "created_at", null: false
    t.index ["assignment_id"], name: "index_sample_data_records_on_assignment_id", unique: true
    t.index ["key"], name: "index_sample_data_records_on_key", unique: true
    t.index ["person_id"], name: "index_sample_data_records_on_person_id", unique: true
    t.index ["user_id"], name: "index_sample_data_records_on_user_id", unique: true
    t.check_constraint "num_nonnulls(user_id, person_id, assignment_id) = 1", name: "sample_data_records_exactly_one_reference"
    t.check_constraint "user_id IS NOT NULL AND key::text ~~ 'account:%'::text OR person_id IS NOT NULL AND key::text ~~ 'person:%'::text OR assignment_id IS NOT NULL AND key::text ~~ 'assignment:%'::text", name: "sample_data_records_key_matches_reference"
  end

  create_table "sessions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "last_active_at", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email_address", null: false
    t.string "name", null: false
    t.string "password_digest"
    t.boolean "admin", default: false, null: false
    t.datetime "deactivated_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "assignments", "people"
  add_foreign_key "assignments", "users", column: "assigned_by_id"
  add_foreign_key "assignments", "users", column: "leader_id"
  add_foreign_key "demo_data_records", "assignments"
  add_foreign_key "demo_data_records", "feedback_entries"
  add_foreign_key "demo_data_records", "people"
  add_foreign_key "demo_data_records", "users"
  add_foreign_key "feedback_entries", "people"
  add_foreign_key "feedback_entries", "users", column: "author_id"
  add_foreign_key "feedback_entry_shares", "assignments"
  add_foreign_key "feedback_entry_shares", "feedback_entries"
  add_foreign_key "feedback_entry_shares", "users", column: "recipient_id"
  add_foreign_key "feedback_entry_shares", "users", column: "revoked_by_id"
  add_foreign_key "feedback_entry_shares", "users", column: "shared_by_id"
  add_foreign_key "invitations", "users"
  add_foreign_key "invitations", "users", column: "invited_by_id"
  add_foreign_key "sample_data_records", "assignments"
  add_foreign_key "sample_data_records", "people"
  add_foreign_key "sample_data_records", "users"
  add_foreign_key "sessions", "users"
end
