class CreateUserProfiles < ActiveRecord::Migration[8.1]
  def change
    create_table :user_profiles, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :first_name
      t.string :last_name
      t.jsonb :riot_store

      t.timestamps
    end

    add_index :user_profiles, :riot_store, using: :gin
  end
end
