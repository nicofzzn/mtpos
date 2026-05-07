# app/controllers/api/v1/base_controller.rb
class Api::V1::BaseController < ApplicationController
  set_current_tenant_through_filter
  # before_action :set_tenant_by_subdomain
  before_action :authorize_request

  private

  def current_user
    @current_user
  end

  # def set_tenant_by_subdomain
  #   begin
  #     case request.subdomain
  #     when "", "www"
  #       set_current_tenant(nil)
  #     else
  #       account = Account.find_by(subdomain: request.subdomain)
  #       set_current_tenant(account)
  #     end
  #   rescue ActiveRecord::RecordNotFound
  #     render_error(:tenant_not_found, "Tenant not found", [], :not_found)
  #   end
  # end

  def authorize_request
    header = request.headers["Authorization"]
    token = header.split(" ").last if header.present?

    decoded_token = JsonWebToken.decode(token)

    if decoded_token
      @current_user = User.find(decoded_token["user_id"])
      set_current_tenant(@current_user.account)
    else
      render_error("unauthrorized", "Invalid Token", [], :unauthorized)
    end
  rescue ActiveRecord::RecordNotFound
    render_error("unauthorized", "User not found", [], :unauthorized)
  end
end
