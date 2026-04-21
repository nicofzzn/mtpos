class Api::V1::AuthenticationController < Api::V1::BaseController
  skip_before_action :authorize_request, only: [ :login, :logout ]

  def login
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      access_token = JsonWebToken.encode({ user_id: user.id })

      refresh_token = RefreshToken.create!(user: user, token: SecureRandom.uuid, expires_at: 7.days.from_now)

      render_success({ access_token: access_token, refresh_token: refresh_token.token })
    else
      render_error("Invalid Credentials", [], :unauthorized)
    end
  end

  def logout
    refresh_token = RefreshToken.find_by(token: params[:refresh_token])

    refresh_token&.destroy

    render_success({ message: "Logged out successfully." })
  end

  def me
    render_success({ user: @current_user.as_json(except: :password_digest) })
  end
end
