# frozen_string_literal: true

module Api
  module V1
    class SessionsController < ApplicationController
      def create
        attrs = auth_params
        email = attrs[:email].to_s.strip.downcase
        user = User.find_by(email: email)
        if user&.authenticate(attrs[:password])
          render json: {
            user: user_response(user),
            token: JsonWebToken.encode(user_id: user.id)
          }, status: :ok
        else
          render json: { error: "Invalid email or password" }, status: :unauthorized
        end
      end

      private

      def auth_params
        source = params[:user].presence || params
        source.permit(:email, :password)
      end
    end
  end
end
