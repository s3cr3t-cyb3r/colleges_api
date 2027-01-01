class AddImageAttributeToCollegesTable < ActiveRecord::Migration[8.1]
  def change
    add_column :colleges, :image_url, :string
  end
end
