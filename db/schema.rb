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

ActiveRecord::Schema[8.1].define(version: 2026_01_05_000005) do
  create_table "field_options", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "field_id", null: false
    t.string "label", null: false
    t.integer "position", default: 0
    t.datetime "updated_at", null: false
    t.string "value", null: false
    t.index ["field_id", "position"], name: "index_field_options_on_field_id_and_position"
    t.index ["field_id"], name: "index_field_options_on_field_id"
  end

  create_table "fields", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "field_type", null: false
    t.integer "form_id", null: false
    t.string "label", null: false
    t.integer "position", default: 0
    t.datetime "updated_at", null: false
    t.index ["form_id", "position"], name: "index_fields_on_form_id_and_position"
    t.index ["form_id"], name: "index_fields_on_form_id"
  end

  create_table "forms", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
  end

  create_table "responses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "field_id", null: false
    t.integer "submission_id", null: false
    t.datetime "updated_at", null: false
    t.text "value"
    t.index ["field_id"], name: "index_responses_on_field_id"
    t.index ["submission_id", "field_id"], name: "index_responses_on_submission_id_and_field_id"
    t.index ["submission_id"], name: "index_responses_on_submission_id"
  end

  create_table "submissions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "form_id", null: false
    t.datetime "updated_at", null: false
    t.index ["form_id"], name: "index_submissions_on_form_id"
  end

  add_foreign_key "field_options", "fields"
  add_foreign_key "fields", "forms"
  add_foreign_key "responses", "fields"
  add_foreign_key "responses", "submissions"
  add_foreign_key "submissions", "forms"
end
