class CreateGroups < ActiveRecord::Migration[8.1]
  def change
    create_table :groups do |t|
      t.string :title, null: false
      t.text :description
      t.string :city, default: "Москва"
      t.decimal :rating, precision: 2, scale: 1, default: 5.0
      t.integer :members_count, null: false, default: 1
      t.references :category, null: false, foreign_key: true
      t.references :organizer, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end