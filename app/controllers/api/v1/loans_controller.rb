# frozen_string_literal: true

module Api
  module V1
    class LoansController < BaseController
      def lent
        loans = current_user.loans_as_lender
          .includes(user_book: :book, :borrower, :lender)
          .order(created_at: :desc)
        render json: loans.map { |loan| loan_response(loan) }
      end

      def borrowed
        loans = current_user.loans_as_borrower
          .includes(user_book: :book, :borrower, :lender)
          .order(created_at: :desc)
        render json: loans.map { |loan| loan_response(loan) }
      end

      def create
        attrs = loan_params
        expected_date = parse_expected_return_date(attrs[:expected_return_date])
        if expected_date.nil?
          render json: { errors: ["Expected return date is required or invalid"] }, status: :unprocessable_entity
          return
        end

        loaned_at = parse_loaned_at(attrs[:loaned_at])
        if loaned_at.nil? && attrs[:loaned_at].present?
          render json: { errors: ["Invalid loaned_at"] }, status: :unprocessable_entity
          return
        end
        loaned_at ||= Time.zone.now

        if attrs[:user_book_id].blank? || attrs[:borrower_id].blank?
          render json: { errors: ["user_book_id and borrower_id are required"] }, status: :unprocessable_entity
          return
        end

        user_book = current_user.user_books.find(attrs[:user_book_id])
        borrower = User.find(attrs[:borrower_id])

        loan = Loan.new(
          user_book: user_book,
          lender: current_user,
          borrower: borrower,
          expected_return_date: expected_date,
          loaned_at: loaned_at
        )

        if loan.save
          render json: loan_response(loan), status: :created
        else
          render json: { errors: loan.errors.full_messages }, status: :unprocessable_entity
        end
      rescue ActiveRecord::RecordNotFound
        render json: { errors: ["User book or borrower not found"] }, status: :not_found
      end

      def complete
        loan = current_user.loans_as_lender.includes(user_book: :book, :borrower).find_by(id: params[:id])
        unless loan
          head :not_found
          return
        end
        unless loan.active?
          render json: { errors: ["Loan is not active"] }, status: :unprocessable_entity
          return
        end

        if loan.update(status: :returned, returned_at: Time.zone.now)
          render json: loan_response(loan)
        else
          render json: { errors: loan.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def loan_params
        source = params[:loan].presence || params
        source.permit(:user_book_id, :borrower_id, :expected_return_date, :loaned_at)
      end

      def parse_expected_return_date(value)
        return nil if value.blank?

        Date.iso8601(value.to_s)
      rescue ArgumentError, TypeError
        nil
      end

      def parse_loaned_at(value)
        return nil if value.blank?

        Time.zone.parse(value.to_s)
      end
    end
  end
end
