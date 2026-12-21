class ProfilesController < ApplicationController
  def show
    @user = Current.user
    @upcoming_events = @user.participating_events.upcoming.limit(3) if @user.respond_to?(:participating_events)
    @upcoming_events ||= Event.upcoming.limit(3)
    @groups = Group.limit(4) if defined?(Group)
    @groups = @user.joined_groups.limit(4)
  end
end
