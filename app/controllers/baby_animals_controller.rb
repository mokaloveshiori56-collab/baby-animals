class BabyAnimalsController < ApplicationController
  def index
    # データを BabyAnimal.all で初期化
    @baby_animals = BabyAnimal.all 

    # --- 1. フリーワード検索 ---
    if params[:keyword].present?
      keyword = params[:keyword].downcase
      # 名前、動物種、動物園名をOR条件で検索 (SQLのLIKE句)
      @baby_animals = @baby_animals.where("lower(name) LIKE :keyword OR lower(species) LIKE :keyword OR lower(zoo_name) LIKE :keyword", keyword: "%#{keyword}%")
    end

    # --- 2. 地域（都道府県）での絞り込み ---
    if params[:prefecture].present?
      @baby_animals = @baby_animals.where(prefecture: params[:prefecture])
    end

    # --- 3. 誕生月での絞り込み ---
    if params[:month].present?
      # SQLのMONTH関数を使って、birth_dateから月を抽出
      @baby_animals = @baby_animals.where("EXTRACT(MONTH FROM birth_date) = ?", params[:month])
    end

    # --- 4. 最終的なソートと表示 ---
    # デフォルトを新着順（birth_date: :desc）に設定
    @baby_animals = @baby_animals.order(birth_date: :desc)
    
  end

  def show
     @baby_animal = BabyAnimal.find(params[:id])
     @album_posts = @baby_animal.album_posts.includes(:user).order(created_at: :desc)
  end

  def calendar
  # URLパラメータ (params[:year], params[:month]) があればそれを使い、なければ現在の日付を使う
  if params[:year].present? && params[:month].present?
    # パラメータから日付を構築。日 (day) は常に1日とする
    @display_date = Date.new(params[:year].to_i, params[:month].to_i, 1)
  else
    @display_date = Date.current
  end
  
  @today = Date.current

  # 表示したい月の最初の日と最後の日を取得
  @start_date = @display_date.beginning_of_month
  @end_date = @display_date.end_of_month
  
  # ★★★ このSQLクエリを修正します (PostgreSQL対応) ★★★
  # この月全体に該当する誕生日データを一括で取得
  @birthdays_in_month = BabyAnimal.where(
    "EXTRACT(MONTH FROM birth_date) = ?", @display_date.month
  ).order(:birth_date)

  # カレンダーの構築に必要な日付の配列を作成
  @calendar_days = []
  
  # 1日から月末までループ
  (@start_date..@end_date).each do |date|
    day_birthdays = @birthdays_in_month.select { |baby| baby.birth_date.day == date.day }
    wday_index = date.wday
    
    @calendar_days << { 
      date: date, 
      wday: wday_index,
      birthdays: day_birthdays 
    }
    end
   end
end