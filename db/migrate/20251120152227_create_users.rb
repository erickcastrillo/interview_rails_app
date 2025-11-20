class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.boolean :is_cool

      t.timestamps
    end
  end
end
