# frozen_string_literal: true

class UserBook < ApplicationRecord
  belongs_to :user
  belongs_to :book

  has_many :loans, dependent: :destroy

  enum :status, { to_read: 0, reading: 1, finished: 2 }

  validates :status, presence: true
  validates :user_id, uniqueness: { scope: :book_id }

  before_update :set_reading_dates

  private

  def set_reading_dates
    if will_save_change_to_status? && reading? && started_reading_at.nil?
      self.started_reading_at = Date.current
    end

    if will_save_change_to_status? && finished? && finished_reading_at.nil?
      self.finished_reading_at = Date.current
    end
  end
end
