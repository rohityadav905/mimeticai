class Addtofieldalternateemailemail < ActiveRecord::Migration[5.0]
  def change
  	change_column :alternate_emails, :email, :string, unique: false
  end
end
