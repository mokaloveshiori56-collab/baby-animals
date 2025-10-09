class User < ApplicationRecord
  has_secure_password

  validates :email, presence: true, uniqueness: true
  validates :username, presence: true, uniqueness: true

  has_many :bookmarks, dependent: :destroy
  has_many :album_posts, dependent: :destroy
  has_many :baby_animals, through: :bookmarks

  def bookmark?(baby_animal)
    # ブックマークテーブル内で、このユーザーがこの動物をブックマークしているレコードがあるか確認
    baby_animals.include?(baby_animal) 
  end

end
