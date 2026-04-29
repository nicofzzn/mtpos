require "test_helper"

class AccountRegistrationServiceTest < ActiveSupport::TestCase
  test "successfully create an account" do
    registration_params = {
      account_name: "Test",
      subdomain: "test",
      name: "John",
      email: "john@example.com",
      password: "123123",
      password_confirmation: "123123"
    }

    result = AccountRegistrationService.call(registration_params)

    assert result.success?
  end
end
