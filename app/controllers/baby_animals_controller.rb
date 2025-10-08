class BabyAnimalsController < ApplicationController
  def index
    @baby_animals = BabyAnimal.order(birth_date: :desc) 
  end
end
