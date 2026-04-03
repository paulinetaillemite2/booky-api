# frozen_string_literal: true

class CreateLoans < ActiveRecord::Migration[7.2]
  def change
    create_table :loans do |t|
      t.references :user_book, null: false, foreign_key: { on_delete: :cascade }
      t.references :lender, null: false, foreign_key: { to_table: :users, on_delete: :cascade }
      t.references :borrower, null: false, foreign_key: { to_table: :users, on_delete: :cascade }
      t.datetime :loaned_at, null: false
      t.date :expected_return_date, null: false
      t.datetime :returned_at
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :loans, :status

    add_check_constraint :loans, "lender_id <> borrower_id", name: "loans_lender_not_borrower"
  end
end
