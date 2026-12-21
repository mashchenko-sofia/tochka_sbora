class Avo::Resources::Group < Avo::BaseResource
  # self.icon = "tabler/outline/users"
  # self.avatar = {
  #   source: :avatar
  # }
  # self.includes = []
  # self.attachments = []
  # self.external_link = -> { main_app.group_path(record) }
  # self.search = {
  #   query: -> { query.ransack(id_eq: q, m: "or").result(distinct: false) }
  # }

  def fields
    field :id, as: :id
    # field :avatar, as: :avatar
    field :title, as: :text
    field :description, as: :textarea
    field :city, as: :text
    field :rating, as: :number
    field :members_count, as: :number
    field :category, as: :belongs_to
    field :organizer, as: :belongs_to
  end
end
