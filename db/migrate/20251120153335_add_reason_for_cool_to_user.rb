class AddReasonForCoolToUser < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :reason_for_cool, :string
  end
end
