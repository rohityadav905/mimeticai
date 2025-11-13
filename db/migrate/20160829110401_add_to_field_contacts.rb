class AddToFieldContacts < ActiveRecord::Migration[5.0]
  def change
  	add_column :contacts, :calling_code, :string
  end
end
