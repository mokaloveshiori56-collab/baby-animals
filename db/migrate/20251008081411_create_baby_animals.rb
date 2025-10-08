class CreateBabyAnimals < ActiveRecord::Migration[7.1]
  def change
    create_table :baby_animals do |t|
      t.string :name
      t.string :species
      t.date :birth_date
      t.string :zoo_name
      t.string :prefecture
      t.string :image_url

      t.timestamps
    end
  end
end
