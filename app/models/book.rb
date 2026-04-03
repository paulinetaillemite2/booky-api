# frozen_string_literal: true

class Book < ApplicationRecord
  has_many :user_books, dependent: :destroy
  has_many :users, through: :user_books

  normalizes :isbn, with: ->(isbn) { isbn.to_s.strip.presence }

  validates :title, :author, presence: true
  validates :isbn, uniqueness: true, allow_blank: true
  validates :pages, numericality: { only_integer: true, greater_than: 0 }, allow_nil: true
end
