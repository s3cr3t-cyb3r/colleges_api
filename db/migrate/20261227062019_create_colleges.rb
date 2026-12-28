class CreateColleges < ActiveRecord::Migration[8.1]
  def change
    create_table :colleges do |t|
      t.string :name
      t.float :acceptance_rate
      t.string :location
      t.boolean :applied

      t.timestamps
    end
  end
end
