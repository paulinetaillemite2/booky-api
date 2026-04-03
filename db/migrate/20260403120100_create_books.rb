# frozen_string_literal: true

class CreateBooks < ActiveRecord::Migration[7.2]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.string :isbn
      t.integer :pages

      t.timestamps
    end

    add_index :books, :isbn, unique: true
    add_index :books, :author
  end
end
