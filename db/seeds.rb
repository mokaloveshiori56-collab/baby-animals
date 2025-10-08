# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

BabyAnimal.destroy_all

# --- ここから赤ちゃん動物のダミーデータ ---

# ゾウの赤ちゃん（タオ）のダミーデータ
BabyAnimal.create!(
  name: 'タオ',
  species: 'アジアゾウ',
  birth_date: Date.new(2023, 10, 29),
  zoo_name: '円山動物園',
  prefecture: '北海道',
  image_url: 'https://placehold.co/600x400/CFC4F2/FFFFFF?text=Placeholder_TAO'
)

# パンダの赤ちゃん（ダミー）のデータ
BabyAnimal.create!(
  name: 'リンリン',
  species: 'ジャイアントパンダ',
  birth_date: Date.new(2025, 9, 1),
  zoo_name: '上野動物園',
  prefecture: '東京',
  image_url: 'https://placehold.co/600x400/D9F2D9/FFFFFF?text=Placeholder_PANDA'
)

puts "シードデータの作成が完了しました！"