Rails.application.routes.draw do
  get 'album_posts/new'
  get 'album_posts/create'
  
  # ==================================
  # 運営者（Admin）向けのルーティング
  # ==================================
  namespace :admin do
    # 赤ちゃん情報登録フォームの表示とデータ保存（/admin/babies/new, /admin/babies/create）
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
  resources :baby_animals, only: [:index, :show]

  # ユーザー認証関連
  resources :users, only: [:new, :create] # 新規登録フォームと処理

  # ログイン・ログアウトのカスタムルート
  get 'login', to: 'sessions#new'        # ログインフォームを表示
  post 'login', to: 'sessions#create'     # ログイン処理を実行
  delete 'logout', to: 'sessions#destroy' # ログアウト処理を実行

  # ブックマーク（おでかけリスト）関連
  resources :bookmarks, only: [:create, :destroy, :index]

  resources :album_posts, only: [:new, :create]
  # ==================================
  # Rails初期設定
  # ==================================
  get "up" => "rails/health#show", as: :rails_health_check
end