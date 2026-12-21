class ParticipationsController < ApplicationController
  before_action :set_event

  def create
    @event.participations.find_or_create_by!(user: Current.user)
    redirect_to @event, notice: "Ты идёшь!"
  end

  def destroy
    @event.participations.where(user: Current.user).destroy_all
    redirect_to @event, notice: "Участие отменено"
  end

  private

  def set_event = @event = Event.friendly.find(params[:event_id])
end