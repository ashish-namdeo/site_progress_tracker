class CreateDailyProgresses < ActiveRecord::Migration[7.0]
  def change
    create_table :daily_progresses do |t|
      t.references :site, null: false, foreign_key: true
      t.date :date
      t.string :work_type
      t.text :description
      t.decimal :quantity_completed
      t.integer :labor_count
      t.decimal :machine_hours
      t.string :weather

      t.timestamps
    end
  end
end
