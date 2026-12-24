class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :omniauthable,
         omniauth_providers: [:google_oauth2]
  has_many :games, dependent: :destroy
  has_many :squares
  has_many :payments, through: :games, dependent: :destroy
  has_many :payment_options, dependent: :destroy
  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }, uniqueness: true
  encrypts :email, deterministic: true

  def all_games
    Game.joins(:squares).includes(:users)
      .where(squares: { user_id: id }).or(
        Game.includes(:users).where(user_id: id)).order(created_at: :desc).distinct
  end

  def self.from_omniauth(auth)
    email = auth.info.email.to_s.downcase
    raise ArgumentError, "Google email is missing or unverified" unless email.present? && google_email_verified?(auth)

    user = find_by(provider: auth.provider, uid: auth.uid) || find_by(email: email)
    if user
      user.update!(provider: auth.provider, uid: auth.uid) if user.provider.blank?
      return user
    end

    create!(
      provider: auth.provider,
      uid: auth.uid,
      email: email,
      name: auth.info.name.presence || email.split("@").first,
      password: Devise.friendly_token.first(20)
    )
  end

  def admin?
    [1, 2].include?(id)
  end

  def self.google_email_verified?(auth)
    raw_info = auth.extra&.raw_info
    verified = raw_info&.email_verified || raw_info&.[]("email_verified") || raw_info&.[](:email_verified)
    verified.to_s == "true"
  end
end
