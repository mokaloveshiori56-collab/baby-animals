class SessionsController < ApplicationController
  
  include SessionsHelper

  helper_method :current_user, :logged_in?
  
  # GET /login (ログインフォームの表示)
  def new
    # フォームを表示するだけなので、処理は特に不要
  end

  # POST /login (ログイン処理)
  def create
    # 1. メールアドレスでユーザーを検索
    user = User.find_by(email: params[:session][:email].downcase)

    # 2. ユーザーが存在し、パスワードが一致するか検証
    if user && user.authenticate(params[:session][:password])
      # ログイン成功
      log_in user # ログイン状態をセッションに保持する（後でヘルパーメソッドを追加します）
      flash[:notice] = "ログインしました！"
      redirect_to root_path
    else
      # ログイン失敗
      flash.now[:alert] = "メールアドレスまたはパスワードが正しくありません。"
      render :new, status: :unprocessable_entity
    end
  end

  # DELETE /logout (ログアウト処理)
  def destroy
    log_out # ログアウト処理（後でヘルパーメソッドを追加します）
    flash[:notice] = "ログアウトしました。"
    redirect_to root_path, status: :see_other
  end
end