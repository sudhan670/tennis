class AddWinnerToMatches < ActiveRecord::Migration[8.1]
  def change
    add_column :matches, :winner_id, :integer
  end
end
