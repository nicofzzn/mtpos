class ProcessOrderService < ApplicationService
  def self.call(params, user)
    ActiveRecord::Base.transaction do
      order = Order.new(
        total_amount: 0,
        user: user,
        status: "completed",
        payment_method: params[:payment_method],
        receipt_number: SecureRandom.uuid
      )

      params[:items].each do |item|
        product = Product.lock.find(item[:product_id])
        quantity = Integer(item[:quantity])

        subtotal = product.price * quantity
        order.total_amount += subtotal

        # Create order item
        order.order_items.build(
          product: product,
          quantity: quantity,
          unit_price: product.price,
          subtotal: subtotal
        )

        # Deduct the Inventory
        product.inventory_transactions.create!(
          user: user,
          transaction_type: InventoryTransaction.transaction_types[:sale],
          quantity: -quantity,
          notes: "Sold in Order ##{order.receipt_number}"
        )
      end

      order.save!

      Result.new(success?: true, data: order)
    rescue ActiveRecord::RecordInvalid => e
      Result.new(success?: false, error: format_errors(e.record))
    rescue ActiveRecord::RecordNotFound => e
      Result.new(success?: false, error: e.message)
    end
  end
end
