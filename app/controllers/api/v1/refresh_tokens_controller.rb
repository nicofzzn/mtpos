class Api::V1::RefreshTokensController < ApplicationController
  def create
    refresh_token = RefreshToken.find_by(token: params[:refresh_token])

    if refresh_token && !refresh_token.expired?
      user = refresh_token.user

      ActiveRecord::Base.transaction do
        new_access_token = JsonWebToken.encode({ user_id: user.id })

        new_refresh_token = RefreshToken.create!(
          user: user,
          token: SecureRandom.uuid,
          expires_at: 7.days.from_now
        )

        refresh_token.destroy!

        render_success({ access_token: new_access_token, refresh_token: new_refresh_token.token })
      end
    else
      render_error("refresh_token_error", "Your session has expired. Please log in again.", [], :unauthorized)
    end
  end
end
