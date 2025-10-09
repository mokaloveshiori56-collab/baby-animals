class AlbumPostsController < ApplicationController
  # ログインしていないユーザーは投稿できないようにする
  before_action :require_login 

  # GET /album_posts/new?baby_animal_id=1 (投稿フォーム表示)
  def new
    @album_post = AlbumPost.new
    # どの動物に関する投稿かを知るためにIDを保持
    @baby_animal = BabyAnimal.find_by(id: params[:baby_animal_id]) 

    # IDがない、または動物が見つからない場合はエラー
    unless @baby_animal
      flash[:alert] = "投稿対象の動物が見つかりませんでした。"
      redirect_to login_path
    end
  end

  # POST /album_posts (投稿処理)
  def create
    @album_post = current_user.album_posts.build(album_post_params)

    if @album_post.save
      flash[:notice] = "成長記録をアルバムに投稿しました！"
      # TODO: 後で詳細ページにリダイレクトする
      # 現在は暫定的にトップページにリダイレクト
      redirect_to root_path 
    else
      flash.now[:alert] = "投稿に失敗しました。コメントを入力してください。"
      # フォーム再表示のために、baby_animalのデータも必要
      @baby_animal = BabyAnimal.find_by(id: @album_post.baby_animal_id) 
      render :new, status: :unprocessable_entity
    end
  end

  private

  def album_post_params
    # photo_url は Active Storage 未導入のため、現在は caption と baby_animal_id のみを許可
    params.require(:album_post).permit(:caption, :baby_animal_id, :photo)
  end

  # ApplicationControllerなどに定義済みのログインチェックメソッドをここで再利用
  def require_login
    unless logged_in?
      flash[:alert] = "アルバムへの投稿にはログインが必要です。"
      redirect_to login_url
    end
  end
end
