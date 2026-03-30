class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :total_cents, null: false
      t.integer :status, null: false, default: 0
      t.datetime :paid_at
      t.string :stripe_checkout_session_id
      t.string :customer_name, null: false
      t.string :customer_email, null: false

      t.timestamps
    end

    add_index :orders, :stripe_checkout_session_id, unique: true
  end
end
