class AddProfileFieldsToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :name, :string unless column_exists?(:users, :name)
    add_column :users, :phone, :string unless column_exists?(:users, :phone)
    add_column :users, :city, :string unless column_exists?(:users, :city)
  end
end
