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

ActiveRecord::Schema[8.1].define(version: 2027_01_02_022905) do
  create_table "garbages", force: :cascade do |t|
    t.string "kind"
    t.integer "week"
    t.boolean "is_every_week"
    t.integer "day"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "off_dates", force: :cascade do |t|
    t.integer "garbage_id", null: false
    t.date "off_date"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["garbage_id"], name: "index_off_dates_on_garbage_id"
  end

  add_foreign_key "off_dates", "garbages"
end
