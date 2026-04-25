class Api::V1::InventoryTransactionsController < Api::V1::BaseController
  # GET /inventory_transactions
  def index
    page = params.fetch(:page, 1)
    per_page = params.fetch(:per_page, 20)

    transactions = InventoryTransaction.includes(:product, :user).order(created_at: :desc)

    # Filter by product (optional)
    if params[:product_id].present?
      transactions = transactions.where(product_id: params[:product_id])
    end

    # Filter by transaction type (optional)
    if params[:transaction_type].present?
      transactions = transactions.where(transaction_type: params[:transaction_type])
    end

    @transactions = transactions.page(page).per(per_page)

    pagination_meta = {
      current_page: page,
      per_page: per_page,
      total_pages: @transactions.total_pages,
      total_count: @transactions.total_count
    }

    render_success({ inventory_transactions: format_transaction(@transactions), meta: pagination_meta })
  end

  private

  def format_transaction(transactions)
    transactions.map do |tx|
      {
        id: tx.id,
        transaction_type: tx.transaction_type,
        quantity: tx.quantity,
        notes: tx.notes,
        product: {
          id: tx.product.id,
          name: tx.product.name
        },
        user: {
          id: tx.user.id,
          name: tx.user.name
        }
      }
    end
  end
end
