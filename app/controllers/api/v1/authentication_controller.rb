class Api::V1::AuthenticationController < Api::V1::BaseController
  def register
    registration_params = params.require(:registration).permit(:account_name, :subdomain, :name, :email, :password)

    result = AccountRegistrationService.call(registration_params)

    if result.success?
      render_success({}, :created)
    else
      render_error("Account Registration Failed", result.error, :unprocessable_entity)
    end
  end
end
