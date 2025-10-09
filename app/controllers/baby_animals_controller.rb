class BabyAnimalsController < ApplicationController
  def index
    @baby_animals = BabyAnimal.order(birth_date: :desc) 
  end

  def show
     @baby_animal = BabyAnimal.find(params[:id])
     @album_posts = @baby_animal.album_posts.includes(:user).order(created_at: :desc)
  end
end

