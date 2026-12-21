class Avo::Resources::Event < Avo::BaseResource
  self.icon = "tabler/outline/calendar-event"
  # self.avatar = {
  #   source: :avatar
  # }
  # self.includes = []
  # self.attachments = []
  # self.external_link = -> { main_app.event_path(record) }
  # self.search = {
  #   query: -> { query.ransack(id_eq: q, m: "or").result(distinct: false) }
  # }

  def fields
    field :id, as: :id
    # field :avatar, as: :avatar
    field :title, as: :text
    field :slug, as: :text
    field :description, as: :textarea
    field :starts_at, as: :date_time
    field :ends_at, as: :date_time
    field :address, as: :text
    field :organizer, as: :belongs_to
    field :category, as: :belongs_to
    field :status, as: :number
    field :visibility, as: :number
    field :capacity, as: :number
    field :online, as: :boolean
  end
end
