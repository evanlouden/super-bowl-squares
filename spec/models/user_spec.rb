require "rails_helper"

RSpec.describe User, type: :model do
  describe ".from_omniauth" do
    it "creates a user from a verified Google identity" do
      user = described_class.from_omniauth(google_auth)

      expect(user).to be_persisted
      expect(user.email).to eq("player@example.com")
      expect(user.name).to eq("Player One")
      expect(user.provider).to eq("google_oauth2")
      expect(user.uid).to eq("google-user-1")
    end

    it "links a verified Google identity to an existing email account" do
      existing_user = described_class.create!(
        email: "player@example.com",
        name: "Existing Player",
        password: "password123"
      )

      user = described_class.from_omniauth(google_auth)

      expect(user).to eq(existing_user)
      expect(user.provider).to eq("google_oauth2")
      expect(user.uid).to eq("google-user-1")
    end

    it "rejects an unverified Google email" do
      auth = google_auth(extra: { raw_info: { email_verified: false } })

      expect { described_class.from_omniauth(auth) }
        .to raise_error(ArgumentError, "Google email is missing or unverified")
    end
  end

  def google_auth(extra: { raw_info: { email_verified: true } })
    OmniAuth::AuthHash.new(
      provider: "google_oauth2",
      uid: "google-user-1",
      info: { email: "player@example.com", name: "Player One" },
      extra: extra
    )
  end
end
