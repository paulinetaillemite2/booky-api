# frozen_string_literal: true

module Api
  module V1
    class UserBooksController < BaseController
      before_action :set_user_book, only: %i[update destroy]

      def index
        render json: filtered_user_books.map { |ub| user_book_response(ub) }
      end

      def create
        book_attrs = book_params.to_h
        title = book_attrs[:title].to_s.strip
        author = book_attrs[:author].to_s.strip
        if title.blank? || author.blank?
          render json: { errors: ["Title and author are required"] }, status: :unprocessable_entity
          return
        end

        status_param = user_book_status_param
        if status_param.present? && !UserBook.statuses.key?(status_param)
          render json: { errors: ["Invalid status"] }, status: :unprocessable_entity
          return
        end

        book = find_or_create_book!(book_attrs.merge(title: title, author: author))
        user_book = current_user.user_books.build(book: book)
        user_book.status = status_param if status_param.present?

        if user_book.save
          render json: user_book_response(user_book), status: :created
        else
          render json: { errors: user_book.errors.full_messages }, status: :unprocessable_entity
        end
      rescue ActiveRecord::RecordInvalid => e
        render json: { errors: e.record.errors.full_messages }, status: :unprocessable_entity
      end

      def update
        attrs = user_book_update_params
        status = attrs[:status].to_s
        if status.blank? || !UserBook.statuses.key?(status)
          render json: { errors: ["Invalid or missing status"] }, status: :unprocessable_entity
          return
        end

        if @user_book.update(attrs)
          render json: user_book_response(@user_book)
        else
          render json: { errors: @user_book.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @user_book.destroy!
        head :no_content
      end

      private

      def set_user_book
        @user_book = current_user.user_books.includes(:book).find_by(id: params[:id])
        head :not_found if @user_book.nil?
      end

      def filtered_user_books
        scope = current_user.user_books.includes(:book)
        if params[:status].present?
          return scope.none unless UserBook.statuses.key?(params[:status])

          scope = scope.where(status: params[:status])
        end
        if params[:author].present?
          a = params[:author].to_s.strip
          scope = scope.joins(:book).where("LOWER(books.author) = LOWER(?)", a)
        end
        scope.order(updated_at: :desc)
      end

      def book_params
        source = params[:book].presence || params
        source.permit(:title, :author, :isbn, :pages)
      end

      def user_book_status_param
        source = params[:user_book].presence || params
        source[:status].presence&.to_s
      end

      def user_book_update_params
        source = params[:user_book].presence || params
        source.permit(:status)
      end

      def find_or_create_book!(attrs)
        title = attrs[:title].to_s.strip
        author = attrs[:author].to_s.strip
        pages = attrs[:pages]
        pages = nil if pages.blank?
        isbn = attrs[:isbn].to_s.strip.presence

        if isbn.present?
          existing = Book.find_by(isbn: isbn)
          return existing if existing

          Book.create!(title: title, author: author, isbn: isbn, pages: pages)
        else
          existing = Book.where("LOWER(title) = LOWER(?) AND LOWER(author) = LOWER(?)", title, author).first
          return existing if existing

          Book.create!(title: title, author: author, pages: pages)
        end
      end
    end
  end
end
