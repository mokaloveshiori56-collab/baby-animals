class BookmarksController < ApplicationController
  include SessionsHelper
  # ログインしていないユーザーはアクセスできないようにする
  before_action :require_login 
  
  # GET /bookmarks (おでかけリストの一覧表示)
  def index
    # ログイン中のユーザーがブックマークした赤ちゃん動物を取得
    # .includes(:baby_animal)でN+1問題を回避
    @bookmarks = current_user.bookmarks.includes(:baby_animal)
  end

  # POST /bookmarks (ブックマークの追加)
  def create
    # ここで改行を入れ、アクション定義とロジックを分離
    baby_animal = BabyAnimal.find(params[:baby_animal_id])
    
    # 既にブックマークされているか確認し、なければ作成する
    unless current_user.bookmark?(baby_animal)
      current_user.bookmarks.create(baby_animal: baby_animal)
      flash[:notice] = "#{baby_animal.name}をおでかけリストに追加しました！"
    end
    
    # 元のページに戻る
    redirect_back_or_to root_path
  end

  # DELETE /bookmarks/:id (ブックマークの削除)
  def destroy
    bookmark = Bookmark.find(params[:id])
    
    # 確実にログインユーザーが所有するブックマークであることを確認
    if bookmark.user_id == current_user.id
      bookmark.destroy
      flash[:notice] = "#{bookmark.baby_animal.name}をおでかけリストから削除しました。"
    end
    
    # destroyアクションの内部でリダイレクトを処理
    redirect_back_or_to bookmarks_path, status: :see_other
  end

  private

  # ログインしていない場合にログイン画面へリダイレクトするメソッド
  def require_login
    unless logged_in?
      flash[:alert] = "おでかけリストを利用するにはログインが必要です。"
      redirect_to login_url
    end
  end
  
  # redirect_back_or_to のためのヘルパー（元のページに戻る）
  def redirect_back_or_to(default, options={})
    redirect_to(request.referer || default, options)
  end
end
