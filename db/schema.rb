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

ActiveRecord::Schema[7.0].define(version: 2026_02_27_095124) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.integer "record_id", null: false
    t.integer "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.integer "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "daily_progresses", force: :cascade do |t|
    t.integer "site_id", null: false
    t.date "date"
    t.string "work_type"
    t.text "description"
    t.decimal "quantity_completed"
    t.integer "labor_count"
    t.decimal "machine_hours"
    t.string "weather"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "labor_cost"
    t.decimal "machine_cost"
    t.decimal "material_cost"
    t.decimal "other_cost"
    t.decimal "total_cost"
    t.string "delay_reason"
    t.index ["site_id"], name: "index_daily_progresses_on_site_id"
  end

  create_table "expenses", force: :cascade do |t|
    t.integer "daily_progress_id", null: false
    t.decimal "labor_cost"
    t.decimal "machine_cost"
    t.decimal "material_cost"
    t.decimal "other_cost"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["daily_progress_id"], name: "index_expenses_on_daily_progress_id"
  end

  create_table "instructions", force: :cascade do |t|
    t.integer "site_id", null: false
    t.integer "daily_progress_id", null: false
    t.text "message"
    t.boolean "created_by_admin"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["daily_progress_id"], name: "index_instructions_on_daily_progress_id"
    t.index ["site_id"], name: "index_instructions_on_site_id"
  end

  create_table "photos", force: :cascade do |t|
    t.integer "daily_progress_id", null: false
    t.string "photo_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["daily_progress_id"], name: "index_photos_on_daily_progress_id"
  end

  create_table "sites", force: :cascade do |t|
    t.string "name"
    t.string "location"
    t.string "client_name"
    t.date "start_date"
    t.date "end_date"
    t.decimal "contract_value"
    t.decimal "target_quantity"
    t.string "unit"
    t.integer "supervisor_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.decimal "payment_received"
    t.index ["supervisor_id"], name: "index_sites_on_supervisor_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.integer "role"
    t.boolean "active", default: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "daily_progresses", "sites"
  add_foreign_key "expenses", "daily_progresses"
  add_foreign_key "instructions", "daily_progresses"
  add_foreign_key "instructions", "sites"
  add_foreign_key "photos", "daily_progresses"
  add_foreign_key "sites", "users", column: "supervisor_id"
end
