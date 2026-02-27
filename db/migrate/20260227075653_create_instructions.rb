class CreateInstructions < ActiveRecord::Migration[7.0]
  def change
    create_table :instructions do |t|
      t.references :site, null: false, foreign_key: true
      t.references :daily_progress, null: false, foreign_key: true
      t.text :message
      t.boolean :created_by_admin

      t.timestamps
    end
  end
end
