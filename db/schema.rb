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

ActiveRecord::Schema[8.1].define(version: 2026_02_05_010003) do
  create_table "bill_splits", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "status"
    t.datetime "updated_at", null: false
  end

  create_table "bills", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.date "due_date", null: false
    t.integer "house_id", null: false
    t.string "name", null: false
    t.boolean "shared", default: true
    t.integer "status", default: 0, null: false
    t.decimal "total_amount", precision: 10, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.index ["due_date"], name: "index_bills_on_due_date"
    t.index ["house_id"], name: "index_bills_on_house_id"
  end

  create_table "budget_configs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.decimal "monthly_income"
    t.integer "payment_day"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_budget_configs_on_user_id"
  end

  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "expenses", force: :cascade do |t|
    t.decimal "amount", null: false
    t.integer "category_id"
    t.datetime "created_at", null: false
    t.string "description"
    t.date "spent_on", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["category_id"], name: "index_expenses_on_category_id"
    t.index ["user_id"], name: "index_expenses_on_user_id"
  end

  create_table "goals", force: :cascade do |t|
    t.boolean "completed", default: false
    t.datetime "created_at", null: false
    t.decimal "current_amount", precision: 10, scale: 2, default: "0.0"
    t.date "deadline"
    t.string "name", null: false
    t.integer "priority", default: 1
    t.decimal "target_amount", precision: 10, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["completed"], name: "index_goals_on_completed"
    t.index ["priority"], name: "index_goals_on_priority"
    t.index ["user_id"], name: "index_goals_on_user_id"
  end

  create_table "house_members", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "house_id", null: false
    t.decimal "percentage"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["house_id"], name: "index_house_members_on_house_id"
    t.index ["user_id"], name: "index_house_members_on_user_id"
  end

  create_table "houses", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "invite_token"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.string "password_digest"
    t.datetime "updated_at", null: false
  end

  create_table "weekly_expenses", force: :cascade do |t|
    t.decimal "amount"
    t.string "category"
    t.datetime "created_at", null: false
    t.string "description"
    t.date "spent_at"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_weekly_expenses_on_user_id"
  end

  create_table "wishlists", force: :cascade do |t|
    t.decimal "amount"
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "priority"
    t.boolean "purchased"
    t.datetime "purchased_at"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_wishlists_on_user_id"
  end

  add_foreign_key "bills", "houses"
  add_foreign_key "budget_configs", "users"
  add_foreign_key "expenses", "categories"
  add_foreign_key "expenses", "users"
  add_foreign_key "goals", "users"
  add_foreign_key "house_members", "houses"
  add_foreign_key "house_members", "users"
  add_foreign_key "weekly_expenses", "users"
  add_foreign_key "wishlists", "users"
end
