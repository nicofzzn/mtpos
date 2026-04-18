class Api::V1::InventoryTransactionsController < Api::V1::BaseController
  before_action :set_inventory_transaction, only: %i[ show update destroy ]

  # GET /inventory_transactions
  def index
    @inventory_transactions = InventoryTransaction.all

    render json: @inventory_transactions
  end

  # GET /inventory_transactions/1
  def show
    render json: @inventory_transaction
  end

  # POST /inventory_transactions
  def create
    @inventory_transaction = InventoryTransaction.new(inventory_transaction_params)

    if @inventory_transaction.save
      render json: @inventory_transaction, status: :created, location: @inventory_transaction
    else
      render json: @inventory_transaction.errors, status: :unprocessable_content
    end
  end

  # PATCH/PUT /inventory_transactions/1
  def update
    if @inventory_transaction.update(inventory_transaction_params)
      render json: @inventory_transaction
    else
      render json: @inventory_transaction.errors, status: :unprocessable_content
    end
  end

  # DELETE /inventory_transactions/1
  def destroy
    @inventory_transaction.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_inventory_transaction
      @inventory_transaction = InventoryTransaction.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def inventory_transaction_params
      params.fetch(:inventory_transaction, {})
    end
end
