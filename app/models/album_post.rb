class AlbumPost < ApplicationRecord
  belongs_to :user
  belongs_to :baby_animal
  has_one_attached :photo 

  validates :caption, presence: true, length: { maximum: 500 }
end
