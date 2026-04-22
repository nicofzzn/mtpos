class Api::V1::RestocksController < Api::V1::BaseController
  def create
    safe_params = params.expect(restock: [ :product_id, :quantity, :notes ])

    product = Product.find(safe_params[:product_id])

    transaction = product.inventory_transactions.create!(
      transaction_type: InventoryTransaction.transaction_types[:restock],
      user: current_user,
      quantity: safe_params[:quantity],
      notes: safe_params[:notes]
    )

    render_success({ transaction: transaction }, :created)
  end
end
