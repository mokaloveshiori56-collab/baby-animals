class BabyAnimal < ApplicationRecord
  has_many :bookmarks, dependent: :destroy 
  has_many :users, through: :bookmarks
  has_many :album_posts, dependent: :destroy

  
  # AlbumPostsとの関連付けもついでに追加しておきましょう
  has_many :album_posts, dependent: :destroy

  validates :name, presence: true, length: { maximum: 50 }
  validates :species, presence: true, length: { maximum: 50 }
  validates :zoo_name, presence: true, length: { maximum: 100 }
  
  # 生まれた日、都道府県、画像URLも必須にする
  validates :birth_date, presence: true
  validates :prefecture, presence: true
  validates :image_url, presence: true


end
