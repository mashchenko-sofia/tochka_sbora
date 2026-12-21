class Category < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  has_many :events, dependent: :restrict_with_error
  validates :name, presence: true, uniqueness: true

  def normalize_friendly_id(text) = text.to_s.parameterize(locale: :ru)
end