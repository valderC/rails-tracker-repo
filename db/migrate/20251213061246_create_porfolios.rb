class CreatePorfolios < ActiveRecord::Migration[8.1]
  def change
    create_table :porfolios do |t|
      t.string :name
      t.integer :user_id
      t.decimal :total_value

      t.timestamps
    end
  end
end
