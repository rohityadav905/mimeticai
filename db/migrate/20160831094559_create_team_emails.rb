class CreateTeamEmails < ActiveRecord::Migration[5.0]
  def change
    create_table :team_emails do |t|
      t.string :email
      t.integer :user_id

      t.timestamps
    end
  end
end
