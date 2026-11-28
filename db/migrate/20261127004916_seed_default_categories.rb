class SeedDefaultCategories < ActiveRecord::Migration[8.1]
  def up
    %w[Equipment Furniture Book Other].each do |category|
      Category.find_or_create_by!(name: category)
    end
  end
  
  def down
    
  end
end
