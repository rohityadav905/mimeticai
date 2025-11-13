class User < ApplicationRecord
  devise :database_authenticatable, :registerable,:confirmable, :recoverable, :rememberable, :trackable, :validatable, :omniauthable, :omniauth_providers => [:google_oauth2]
  has_many :events
  has_many :contacts
  has_many :contact_types, through: :contacts
  has_many :alternate_emails
  has_many :subscriptions
  has_many :team_details
  has_many :team_emails
end
