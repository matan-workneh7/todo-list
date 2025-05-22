class CreateTodos < ActiveRecord::Migration[8.0]
  def change
    create_table :todos do |t|
      t.string :title
      t.string :dicreption
      t.string :status

      t.timestamps
    end
  end
end
