class CreateExpenses < ActiveRecord::Migration[7.0]
  def change
    create_table :expenses do |t|
      t.references :daily_progress, null: false, foreign_key: true
      t.decimal :labor_cost
      t.decimal :machine_cost
      t.decimal :material_cost
      t.decimal :other_cost

      t.timestamps
    end
  end
end
