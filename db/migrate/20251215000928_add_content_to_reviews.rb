class AddContentToReviews < ActiveRecord::Migration[8.1]
  def change
    add_column :reviews, :content, :text
  end
end
