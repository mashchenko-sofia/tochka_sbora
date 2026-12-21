class AddProfileToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :name, :string, null: false, default: ""
    add_column :users, :city, :string
    add_column :users, :bio, :text
    add_column :users, :status_text, :string
    add_column :users, :role, :integer, null: false, default: 0
    add_column :users, :looking_for_company, :boolean, null: false, default: false
    add_column :users, :private_profile, :boolean, null: false, default: false
  end
end
