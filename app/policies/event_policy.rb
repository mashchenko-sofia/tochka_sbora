class EventPolicy < ApplicationPolicy
  def index? = true
  def show?  = (record.published? && record.visibility_open?) || owner_or_admin?
  def create? = user.present?
  def update? = owner_or_admin?

  class Scope < Scope
    def resolve = scope.published.visibility_open
  end

  private

  def owner_or_admin?
    user.present? && (user.admin? || record.organizer_id == user.id)
  end
end