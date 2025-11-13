class CreateTeamRoles < ActiveRecord::Migration[5.0]
  def change
    create_table :team_roles do |t|
      t.string :name

      t.timestamps
    end
  end
end
