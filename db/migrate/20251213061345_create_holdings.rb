class CreateHoldings < ActiveRecord::Migration[8.1]
  def change
    create_table :holdings do |t|
      t.references :portfolio, null: false, foreign_key: true
      t.string :ticker
      t.string :name
      t.decimal :quantity
      t.decimal :purchase_price
      t.decimal :current_price
      t.string :asset_class

      t.timestamps
    end
  end
end
