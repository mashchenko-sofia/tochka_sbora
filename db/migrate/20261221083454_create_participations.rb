class CreateParticipations < ActiveRecord::Migration[8.1]
  def change
    create_table :participations do |t|
      t.references :user, null: false, foreign_key: true
      t.references :event, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.boolean :looking_for_company, null: false, default: false
      t.timestamps
    end
    add_index :participations, [:user_id, :event_id], unique: true
  end
end
