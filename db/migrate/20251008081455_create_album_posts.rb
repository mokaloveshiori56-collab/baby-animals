class CreateAlbumPosts < ActiveRecord::Migration[7.1]
  def change
    create_table :album_posts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :baby_animal, null: false, foreign_key: true
      t.text :caption

      t.timestamps
    end
  end
end
