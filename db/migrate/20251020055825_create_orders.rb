class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.references :restaurant, null: false, foreign_key: true
      t.string :status
      t.decimal :total_amount
      t.text :delivery_address
      t.string :payment_method

      t.timestamps
    end
  end
end
