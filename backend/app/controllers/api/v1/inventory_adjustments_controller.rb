class Api::V1::InventoryAdjustmentsController < Api::V1::BaseController
  def create
    safe_params = params.expect(adjustment: [ :product_id, :actual_count, :notes ])
    product = Product.find(safe_params[:product_id])

    begin
      actual_count = Integer(safe_params[:actual_count])
    rescue ArgumentError, TypeError
      return render_error("inventory_adjustment_error", "Validation Failed", [ { field: "actual_count", message: "must be a number" } ], :unprocessable_entity)
    end

    # If the system has 12 and actual count is 10, the difference is 2.
    difference = actual_count - product.current_stock

    if difference == 0
      return render_error("inventory_adjustment_error", "System count already match actual count.", nil, :unprocessable_entity)
    end

    transaction = product.inventory_transactions.create!(
      transaction_type: InventoryTransaction.transaction_types[:adjustment],
      quantity: difference,
      user: current_user,
      notes: safe_params[:notes]
    )

    render_success({ transaction: transaction }, :created)
  end
end
