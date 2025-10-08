class Bookmark < ApplicationRecord
  belongs_to :user
  belongs_to :baby_animal

  validates :user_id, uniqueness: { scope: :baby_animal_id }
end
