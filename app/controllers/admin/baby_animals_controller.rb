class Admin::BabyAnimalsController < ApplicationController
  def new
    @baby_animal = BabyAnimal.new
  end

  def create
    @baby_animal = BabyAnimal.new(baby_animal_params)

    if @baby_animal.save
      flash[:notice] = "新しい赤ちゃん動物の情報を登録しました！"
      redirect_to root_path # 登録成功後はトップページへ
    else
      # 失敗時はエラーメッセージと共にフォームを再表示
      flash.now[:alert] = "登録に失敗しました。入力内容を確認してください。"
      render :new, status: :unprocessable_entity
   end
  end

  def preview
     @baby_animal = BabyAnimal.new(baby_animal_params)
    
  end
  private

  # Strong Parameters: 許可されたカラムを定義
  def baby_animal_params
    params.require(:baby_animal).permit(:name, :species, :birth_date, :zoo_name, :prefecture, :image_url)
  end
end