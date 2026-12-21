class SearchesController < ApplicationController
  allow_unauthenticated_access

  def index
    @query = params[:q].to_s.strip

    if @query.present?
      pattern = "%#{ActiveRecord::Base.sanitize_sql_like(@query)}%"

      @events = Event.where("title ILIKE :q OR description ILIKE :q", q: pattern)
      @groups = defined?(Group) ? Group.where("title ILIKE :q OR description ILIKE :q", q: pattern) : []
    else
      @events = []
      @groups = []
    end
  end
end
