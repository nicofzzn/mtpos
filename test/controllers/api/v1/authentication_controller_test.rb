require "test_helper"

class Api::V1::AuthenticationControllerTest < ActionDispatch::IntegrationTest
  setup do
    ActsAsTenant.current_tenant = accounts(:one)
  end

  test "should login user" do
    authenticate_params = {
      email: users(:one).email,
      password: "123123"
    }

    post api_v1_login_url subdomain: ActsAsTenant.current_tenant.subdomain, params: authenticate_params, as: :json
    assert_response :success
  end

  # Login with wrong subdomain
  test "should not login user with wrong subdomain" do
    authenticate_params = {
      email: users(:two).email,
      password: "123123"
    }

    post api_v1_login_url subdomain: ActsAsTenant.current_tenant.subdomain, params: authenticate_params, as: :json
    assert_response :unauthorized
  end
end
