class BabyAnimal < ApplicationRecord
  has_many :bookmarks, dependent: :destroy 
  has_many :users, through: :bookmarks
  
  # AlbumPostsとの関連付けもついでに追加しておきましょう
  has_many :album_posts, dependent: :destroy
end
