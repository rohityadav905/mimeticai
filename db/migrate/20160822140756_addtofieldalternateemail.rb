class Addtofieldalternateemail < ActiveRecord::Migration[5.0]
  def change
  	add_column :alternate_emails, :my_calendar, :boolean, :default => false
  	add_column :alternate_emails, :my_birthday, :boolean, :default => false
  end
end
