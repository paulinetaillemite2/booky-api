# frozen_string_literal: true

class CreateUserBooks < ActiveRecord::Migration[7.2]
  def change
    create_table :user_books do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.references :book, null: false, foreign_key: { on_delete: :cascade }
      t.integer :status, null: false, default: 0
      t.date :started_reading_at
      t.date :finished_reading_at

      t.timestamps
    end

    add_index :user_books, %i[user_id book_id], unique: true
    add_index :user_books, :status
  end
end
