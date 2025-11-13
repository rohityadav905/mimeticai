class Addtofielduser < ActiveRecord::Migration[5.0]
  def change
  	add_column :users, :remaining_day, :datetime, :null => false
  end
end
