Rails.application.routes.draw do
  
  # 成長アルバム投稿フォームへの個別GETルートは不要（resourcesで定義済みのnewアクションが対応）
  # get 'album_posts/new' は削除

  # ==================================
  # 運営者（Admin）向けのルーティング
  # ==================================
  namespace :admin do
    # resourcesで定義することで、get/postの重複を解消
    get 'babies/new', to: 'baby_animals#new'
    post 'babies', to: 'baby_animals#create'
    
    # プレビュー機能のカスタムルート (Ajax通信用)
    post 'babies/preview', to: 'baby_animals#preview'
  end 

  # ==================================
  # 一般ユーザー向けのルーティング
  # ==================================
  
  # アプリのトップページ ("/")
  root 'baby_animals#index'
  
  # ★★★ ここに calendar ルートを追加 ★★★
  resources :baby_animals, only: [:index, :show] do
    collection do
      get 'calendar' # GET /baby_animals/calendar に対応
    end
  end
  # ★★★ 追記はここまで ★★★

  # ユーザー認証関連
  resources :users, only: [:new, :create] # 新規登録フォームと処理

  # ログイン・ログアウトのカスタムルート
  get 'login', to: 'sessions#new'        # ログインフォームを表示
  post 'login', to: 'sessions#create'     # ログイン処理を実行
  delete 'logout', to: 'sessions#destroy' # ログアウト処理を実行

  # ブックマーク（おでかけリスト）関連
  resources :bookmarks, only: [:create, :destroy, :index]

  # 成長アルバム投稿
  resources :album_posts, only: [:new, :create]
  
  # ==================================
  # Rails初期設定
  # ==================================
  get "up" => "rails/health#show", as: :rails_health_check
end