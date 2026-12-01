class SeedDefaultCategories < ActiveRecord::Migration[8.1]
  def up
    %w[Equipment Furniture Book Other].each do |category|
      Category.find_or_create_by!(name: category)
    end
  end
  
  def down
    Category.where(name: %w[Equipment Furniture Book Other]).delete_all
  end
end
