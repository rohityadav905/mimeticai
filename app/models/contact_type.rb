class ContactType < ApplicationRecord
	has_many :contacts
  has_many :users, through: :contacts
end
