class CreateEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :events do |t|
      t.string :title
      t.string :slug
      t.text :description
      t.datetime :starts_at
      t.datetime :ends_at
      t.string :address
      t.references :organizer, null: false, foreign_key: { to_table: :users }
      t.references :category, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.integer :visibility, null: false, default: 0
      t.integer :capacity
      t.boolean :online, null: false, default: false
      t.integer :participations_count, null: false, default: 0
      t.timestamps
    end
    add_index :events, :slug, unique: true
    add_index :events, :starts_at
  end
end
