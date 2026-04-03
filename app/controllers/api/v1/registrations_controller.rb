# frozen_string_literal: true

module Api
  module V1
    class RegistrationsController < ApplicationController
      def create
        user = User.new(user_params)
        if user.save
          render json: {
            user: user_response(user),
            token: JsonWebToken.encode(user_id: user.id)
          }, status: :created
        else
          render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
        end
      end

      private

      def user_params
        source = params[:user].presence || params
        source.permit(:email, :password, :password_confirmation, :username)
      end
    end
  end
end
