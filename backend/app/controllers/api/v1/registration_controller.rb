class Api::V1::RegistrationController < Api::V1::BaseController
  skip_before_action :authorize_request

  def create
    registration_params = params.require(:registration).permit(:account_name, :subdomain, :name, :email, :password)

    result = AccountRegistrationService.call(registration_params)

    if result.success?
      render_success({}, :created)
    else
      render_error("registration_error", "Account Registration Failed", result.errors, :unprocessable_entity)
    end
  end
end
