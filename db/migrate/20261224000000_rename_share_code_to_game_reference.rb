class RenameShareCodeToGameReference < ActiveRecord::Migration[8.1]
  def change
    rename_column :games, :share_code, :game_reference
  end
end
