# frozen_string_literal: true

class User < ApplicationRecord
  has_secure_password

  has_many :user_books, dependent: :destroy
  has_many :books, through: :user_books
  has_many :loans_as_lender, class_name: "Loan", foreign_key: :lender_id, inverse_of: :lender, dependent: :destroy
  has_many :loans_as_borrower, class_name: "Loan", foreign_key: :borrower_id, inverse_of: :borrower, dependent: :destroy

  normalizes :email, with: ->(e) { e.to_s.strip.downcase.presence }

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :username, length: { maximum: 100 }, allow_blank: true
end
