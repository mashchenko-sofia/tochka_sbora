class Participation < ApplicationRecord
  belongs_to :user
  belongs_to :event, counter_cache: true
  enum :status, { going: 0, waitlist: 1, pending: 2 }
  validates :user_id, uniqueness: { scope: :event_id }
end