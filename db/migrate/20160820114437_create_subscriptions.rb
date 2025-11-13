class CreateSubscriptions < ActiveRecord::Migration[5.0]
  def change
    create_table :subscriptions do |t|
      t.string :customer_id
      t.string :plan_id
      t.integer :user_id

      t.timestamps
    end
  end
end
