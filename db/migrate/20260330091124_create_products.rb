class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.integer :category, null: false
      t.text :description, null: false
      t.integer :price_cents, null: false
      t.string :badge
      t.string :emoji, null: false
      t.integer :position, null: false, default: 0
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :products, :position
  end
end
