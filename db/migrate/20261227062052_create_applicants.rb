class CreateApplicants < ActiveRecord::Migration[8.1]
  def change
    create_table :applicants do |t|
      t.string :name
      t.float :gpa
      t.string :extracurriculars
      t.string :major
      t.string :email

      t.timestamps
    end
  end
end
