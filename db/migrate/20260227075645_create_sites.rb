class CreateSites < ActiveRecord::Migration[7.0]
  def change
    create_table :sites do |t|
      t.string :name
      t.string :location
      t.string :client_name
      t.date :start_date
      t.date :end_date
      t.decimal :contract_value
      t.decimal :target_quantity
      t.string :unit
      t.references :supervisor, null: true, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
