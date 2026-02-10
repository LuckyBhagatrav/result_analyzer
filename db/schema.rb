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

ActiveRecord::Schema[7.0].define(version: 2026_02_10_051232) do
  create_table "daily_result_stats", force: :cascade do |t|
    t.date "date"
    t.string "subject"
    t.integer "daily_low"
    t.integer "daily_high"
    t.integer "result_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["date", "subject"], name: "index_daily_result_stats_on_date_and_subject", unique: true
  end

  create_table "monthly_average_results", force: :cascade do |t|
    t.date "run_date"
    t.string "subject"
    t.decimal "avg_daily_low"
    t.decimal "avg_daily_high"
    t.integer "result_count"
    t.date "start_date"
    t.date "end_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["run_date", "subject"], name: "index_monthly_average_results_on_run_date_and_subject", unique: true
  end

  create_table "test_results", force: :cascade do |t|
    t.string "student_name"
    t.string "subject"
    t.integer "marks"
    t.datetime "generated_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["subject", "generated_at"], name: "index_test_results_on_subject_and_generated_at"
  end

end
