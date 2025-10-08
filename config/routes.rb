Rails.application.routes.draw do
  # アプリのトップページ
  root 'baby_animals#index'

  # ユーザー認証関連
  resources :users, only: [:new, :create]

  # ログイン・ログアウトのカスタムルート
  get 'login', to: 'sessions#new'        # ログインフォームを表示 (GET)
  post 'login', to: 'sessions#create'     # ログイン処理を実行 (POST)
  delete 'logout', to: 'sessions#destroy' # ログアウト処理を実行 (DELETE)

  # ブックマーク（おでかけリスト）関連
  resources :bookmarks, only: [:create, :destroy, :index]

  # Reveal health status... (Rails初期設定)
  get "up" => "rails/health#show", as: :rails_health_check
end
