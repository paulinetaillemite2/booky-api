# frozen_string_literal: true

class Loan < ApplicationRecord
  belongs_to :user_book
  belongs_to :lender, class_name: "User", inverse_of: :loans_as_lender
  belongs_to :borrower, class_name: "User", inverse_of: :loans_as_borrower

  enum :status, { active: 0, returned: 1 }

  validates :loaned_at, :expected_return_date, presence: true
  validate :book_belongs_to_lender
  validate :book_not_already_loaned
  validate :lender_and_borrower_different
  validate :expected_return_after_loan

  private

  def book_belongs_to_lender
    return unless user_book && lender_id

    return if user_book.user_id == lender_id

    errors.add(:base, "You can only loan your own books")
  end

  def book_not_already_loaned
    return unless user_book

    scope = user_book.loans.active
    scope = scope.where.not(id: id) if persisted?
    return unless scope.exists?

    errors.add(:base, "This book is already loaned to someone")
  end

  def lender_and_borrower_different
    return if lender_id.blank? || borrower_id.blank?
    return unless lender_id == borrower_id

    errors.add(:base, "You cannot loan a book to yourself")
  end

  def expected_return_after_loan
    return unless loaned_at && expected_return_date

    return if expected_return_date > loaned_at.to_date

    errors.add(:expected_return_date, "must be after the loan date")
  end
end
