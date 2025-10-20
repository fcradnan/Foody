class CreateDishes < ActiveRecord::Migration[8.0]
  def change
    create_table :dishes do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.boolean :available
      t.references :restaurant, null: false, foreign_key: true
      t.string :category

      t.timestamps
    end
  end
end
