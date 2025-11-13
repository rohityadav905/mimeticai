class CreateTeamDetails < ActiveRecord::Migration[5.0]
  def change
    create_table :team_details do |t|
      t.integer :user_id
      t.string :company_name
      t.string :company_domain

      t.timestamps
    end
  end
end
