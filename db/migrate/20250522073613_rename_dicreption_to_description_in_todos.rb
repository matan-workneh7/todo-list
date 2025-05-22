class RenameDicreptionToDescriptionInTodos < ActiveRecord::Migration[7.1]
  def change
    rename_column :todos, :dicreption, :description
  end
end
