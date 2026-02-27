class FlattenExpensesIntoDailyProgress < ActiveRecord::Migration[7.0]
  def change
    add_column :daily_progresses, :labor_cost, :decimal
    add_column :daily_progresses, :machine_cost, :decimal
    add_column :daily_progresses, :material_cost, :decimal
    add_column :daily_progresses, :other_cost, :decimal
    add_column :daily_progresses, :total_cost, :decimal
    add_column :daily_progresses, :delay_reason, :string
  end
end
