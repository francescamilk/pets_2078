class AddReturnedStatusToPet < ActiveRecord::Migration[7.1]
  def change
    add_column :pets, :is_returned, :boolean, default: false
  end
end
