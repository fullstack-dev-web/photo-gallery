class CreatePhotos < ActiveRecord::Migration[8.1]
  def change
    create_table :photos do |t|
      t.string :external_id
      t.string :url
      t.string :photographer
      t.string :photographer_url
      t.string :src_medium
      t.string :alt

      t.timestamps
    end
    add_index :photos, :external_id, unique: true
  end
end
