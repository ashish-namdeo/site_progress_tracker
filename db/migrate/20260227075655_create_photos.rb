class CreatePhotos < ActiveRecord::Migration[7.0]
  def change
    create_table :photos do |t|
      t.references :daily_progress, null: false, foreign_key: true
      t.string :photo_type

      t.timestamps
    end
  end
end
