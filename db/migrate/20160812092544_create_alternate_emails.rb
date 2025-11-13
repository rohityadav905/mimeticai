class CreateAlternateEmails < ActiveRecord::Migration[5.0]
  def change

    create_table :alternate_emails do |t|
      t.string :email,         unique: true
      t.integer :user_id
      t.string :email_type

      t.timestamps
      
    end
  end
end
