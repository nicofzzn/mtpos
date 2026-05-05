class AccountRegistrationService < ApplicationService
  def self.call(params)
    ActiveRecord::Base.transaction do
      account = Account.create!(name: params[:account_name], subdomain: params[:subdomain])

      user = account.users.create!(
        name: params[:name],
        email: params[:email],
        password: params[:password],
        password_confirmation: params[:password_confirmation],
        role: "admin"
      )

      Result.new(success?: true, data: { account: account, user: user })
    end
  rescue ActiveRecord::RecordInvalid => e
    Result.new(success?: false, errors: format_errors(e.record))
  end
end
