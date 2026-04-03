# frozen_string_literal: true

require "jwt"

class JsonWebToken
  ALGORITHM = "HS256"
  EXPIRY = 24.hours

  class << self
    def encode(payload)
      body = payload.stringify_keys.merge("exp" => EXPIRY.from_now.to_i)
      JWT.encode(body, secret, ALGORITHM)
    end

    def decode(token)
      return nil if token.blank?

      JWT.decode(token, secret, true, { algorithm: ALGORITHM }).first.symbolize_keys
    rescue JWT::DecodeError, JWT::ExpiredSignature
      nil
    end

    def secret
      ENV["JWT_SECRET_KEY"].presence || default_secret
    end

    def default_secret
      return Rails.application.secret_key_base unless Rails.env.production?

      raise "JWT_SECRET_KEY must be set in production"
    end
  end
end
