class Event < ApplicationRecord
  extend FriendlyId
  friendly_id :title, use: :slugged

  belongs_to :organizer, class_name: "User"
  belongs_to :category
  has_many :participations, dependent: :destroy
  has_many :participants, through: :participations, source: :user
  has_one_attached :cover

  enum :status, { draft: 0, published: 1, cancelled: 2, finished: 3 }
  enum :visibility, { open: 0, invite_only: 1, closed: 2 }, prefix: :visibility

  validates :title, presence: true, length: { maximum: 120 }
  validates :starts_at, presence: true
  validates :capacity, numericality: { greater_than: 0 }, allow_nil: true

  scope :upcoming, -> { where("starts_at >= ?", Time.current).order(:starts_at) }

  def normalize_friendly_id(text) = text.to_s.parameterize(locale: :ru)
end