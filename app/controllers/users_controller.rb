class UsersController < ApplicationController
  def new
    @user = User.new 
  end

  def create
    @user = User.new(user_params)

    if @user.save
      log_in @user 
      # 登録成功後、トップページなどにリダイレクト（後でログイン処理を追加します）
      flash[:notice] = "アカウントの作成に成功しました！"
      redirect_to root_path 
    else
      # 登録失敗時、もう一度フォームを表示（エラーメッセージがフォームに表示されます）
      render :new, status: :unprocessable_entity 
    end # ★★★ 追記されたend ★★★
  end

  private

  # Strong Parameters: 許可されたパラメータのみを受け付ける
  def user_params
    params.require(:user).permit(:username, :email, :password, :password_confirmation)
  end
end