class Api::V1::UsersController < Api::V1::BaseController
  before_action :set_user, only: %i[ show update destroy ]

  # GET /users
  def index
    @users = User.all

    render_success({ users: @users })
  end

  # GET /users/1
  def show
    render_success({ user: @user })
  end

  # POST /users
  def create
    @user = User.create!(**user_params, role: "cashier")

    render_success({ user: @user }, :created)
  end

  # PATCH/PUT /users/1
  def update
    @user.update!(user_params)

    render_success({ user: @user })
  end

  # DELETE /users/1
  def destroy
    @user.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.expect(user: [ :name, :email, :password, :password_confirmation ])
    end
end
