class CreateRestaurants < ActiveRecord::Migration[8.0]
  def change
    create_table :restaurants do |t|
      t.string :name
      t.text :description
      t.text :address
      t.references :user, null: false, foreign_key: true
      t.string :category

      t.timestamps
    end
  end
end
