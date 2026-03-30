class CreateOrderItems < ActiveRecord::Migration[8.1]
  def change
    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :category, null: false
      t.integer :unit_price_cents, null: false
      t.integer :quantity, null: false
      t.string :emoji, null: false

      t.timestamps
    end
  end
end
