class CreateContacts < ActiveRecord::Migration[5.0]
  def change
    create_table :contacts do |t|
      t.string :contact_name
      t.integer :user_id
      t.integer :contact_type_id

      t.timestamps
    end
  end
end
