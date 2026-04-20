class Api::V1::AuthenticationController < Api::V1::BaseController
  skip_before_action :authorize_request, only: [ :login, :register ]

  def register
    registration_params = params.require(:registration).permit(:account_name, :subdomain, :name, :email, :password)

    result = AccountRegistrationService.call(registration_params)

    if result.success?
      render_success({}, :created)
    else
      render_error("Account Registration Failed", result.error, :unprocessable_entity)
    end
  end

  def login
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      token = JsonWebToken.encode(user_id: user.id)

      render_success({ token: token })
    else
      render_error("Invalid Credentials", [], :unauthorized)
    end
  end

  def me
    render_success({ user: @current_user.as_json(except: :password_digest) })
  end
end
