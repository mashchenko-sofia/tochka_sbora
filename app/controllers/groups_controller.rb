class GroupsController < ApplicationController
  allow_unauthenticated_access

  def index
    @groups = Group.includes(:category, :organizer).order(members_count: :desc)

    if params[:q].present?
      pattern = "%#{ActiveRecord::Base.sanitize_sql_like(params[:q].strip)}%"
      @groups = @groups.where("title ILIKE :q OR description ILIKE :q OR city ILIKE :q", q: pattern)
    end

    case params[:size]
    when "small"
      @groups = @groups.where("members_count < ?", 200)
    when "medium"
      @groups = @groups.where(members_count: 200..450)
    when "large"
      @groups = @groups.where("members_count > ?", 450)
    end

    @groups = @groups.where(city: params[:city]) if params[:city].present?
  end
  
  def show
    @group = Group.find(params[:id])
    @events = Event.where(category: @group.category).upcoming.limit(6)
  end
end