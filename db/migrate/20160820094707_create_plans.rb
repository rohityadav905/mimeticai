class CreatePlans < ActiveRecord::Migration[5.0]
  def change
    create_table :plans do |t|
      t.integer :amount
      t.string :currency
      t.string :interval
      t.string :name

      t.timestamps
    end
  end
end
