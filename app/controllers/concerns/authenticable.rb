# frozen_string_literal: true

module Authenticable
  extend ActiveSupport::Concern

  private

  def authenticate_user!
    payload = JsonWebToken.decode(bearer_token)
    @current_user = User.find_by(id: payload&.dig(:user_id))
    return if @current_user

    render json: { error: "Unauthorized" }, status: :unauthorized
  end

  def current_user
    @current_user
  end

  def bearer_token
    header = request.headers["Authorization"].to_s
    type, token = header.split(/\s+/, 2)
    token if type == "Bearer"
  end
end
