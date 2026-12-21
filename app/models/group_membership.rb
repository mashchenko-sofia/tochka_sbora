class GroupMembership < ApplicationRecord
  belongs_to :user
  belongs_to :group

  validates :user_id, uniqueness: { scope: :group_id }

  after_create  -> { group.increment!(:members_count) }
  after_destroy -> { group.decrement!(:members_count) if group.members_count > 0 }
end