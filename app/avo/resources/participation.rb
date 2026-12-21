class Avo::Resources::Participation < Avo::BaseResource
  # self.icon = "tabler/outline/users"
  # self.avatar = {
  #   source: :avatar
  # }
  # self.includes = []
  # self.attachments = []
  # self.external_link = -> { main_app.participation_path(record) }
  # self.search = {
  #   query: -> { query.ransack(id_eq: q, m: "or").result(distinct: false) }
  # }

  def fields
    field :id, as: :id
    # field :avatar, as: :avatar
    field :user, as: :belongs_to
    field :event, as: :belongs_to
    field :status, as: :number
    field :looking_for_company, as: :boolean
  end
end
