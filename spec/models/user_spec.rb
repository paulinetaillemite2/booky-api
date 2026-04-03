# frozen_string_literal: true

require "rails_helper"

RSpec.describe User, type: :model do
  def build_user(**attrs)
    described_class.new(
      email: "reader@example.com",
      password: "password123",
      password_confirmation: "password123",
      **attrs
    )
  end

  it "is valid with email and password" do
    expect(build_user).to be_valid
  end

  it "requires email" do
    expect(build_user(email: nil)).not_to be_valid
  end

  it "requires a plausible email format" do
    expect(build_user(email: "not-an-email")).not_to be_valid
  end

  it "rejects duplicate email (case-insensitive after normalize)" do
    create_attrs = { email: "same@example.com", password: "password123", password_confirmation: "password123" }
    described_class.create!(create_attrs)
    duplicate = build_user(email: "SAME@EXAMPLE.COM")
    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:email]).to be_present
  end

  it "rejects password confirmation mismatch" do
    user = build_user(password_confirmation: "other")
    expect(user).not_to be_valid
  end

  it "allows blank username" do
    expect(build_user(username: nil)).to be_valid
  end

  it "rejects username longer than 100 characters" do
    expect(build_user(username: "a" * 101)).not_to be_valid
  end
end
