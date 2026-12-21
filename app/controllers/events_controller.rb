class EventsController < ApplicationController
  allow_unauthenticated_access only: %i[index show]
  before_action :resume_session, only: %i[index show]
  before_action :set_event, only: %i[show edit update]

  def index
    @categories = Category.order(:position)
    @events = policy_scope(Event).upcoming.includes(:category, :organizer)
    @events = @events.where(category: Category.friendly.find(params[:category])) if params[:category].present?

    # 1. Текстовый поиск
    if params[:q].present?
        pattern = "%#{ActiveRecord::Base.sanitize_sql_like(params[:q].strip)}%"
        @events = @events.where("events.title ILIKE :q OR events.description ILIKE :q OR events.address ILIKE :q", q: pattern)
    end

    # 2. Фильтр по дню (starts_at)
    case params[:day]
    when "today"
        @events = @events.where(starts_at: Time.current.all_day)
    when "tomorrow"
        @events = @events.where(starts_at: 1.day.from_now.all_day)
    when "weekend"
        saturday = Time.current.end_of_week - 1.day
        @events = @events.where(starts_at: saturday.beginning_of_day..Time.current.end_of_week)
    when "week"
        @events = @events.where(starts_at: Time.current..Time.current.end_of_week)
    end

    # 3. Фильтр по размеру компании (capacity)
    case params[:size]
    when "small"  # камерные встречи до 10 чел.
        @events = @events.where("capacity <= ?", 10)
    when "medium" # от 11 до 30 чел.
        @events = @events.where(capacity: 11..30)
    when "large"  # больше 30 чел. или без ограничений
        @events = @events.where("capacity > ? OR capacity IS NULL", 30)
    end

    # 4. Фильтр по формату (online)
    case params[:format_type]
    when "online"
        @events = @events.where(online: true)
    when "offline"
        @events = @events.where(online: false)
    end
  end



  def show
    authorize @event
    @participation = Current.user && @event.participations.find_by(user: Current.user)
  end

  def new
    @event = Event.new(starts_at: 1.week.from_now.change(min: 0))
    authorize @event
  end

  def create
    @event = Event.new(event_params.merge(organizer: Current.user, status: :published))
    authorize @event
    if @event.save
      redirect_to @event, notice: "Событие создано"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit = authorize(@event)

  def update
    authorize @event
    if @event.update(event_params)
      redirect_to @event, notice: "Сохранено"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_event = @event = Event.friendly.find(params[:id])

  def event_params
    params.expect(event: %i[title description starts_at ends_at address category_id capacity online cover])
  end
end