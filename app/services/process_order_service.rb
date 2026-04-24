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

      params[:items].each_with_index do |item, index|
        product = Product.lock.find(item[:product_id])

        begin
          quantity = Integer(item[:quantity])
        rescue ArgumentError, TypeError
          return Result.new(success?: false, errors: [ {
            field: "items[#{index}].quantity",
            message: "must be a number"
          } ])
        end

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
      Result.new(success?: false, errors: format_errors(e.record))
    rescue ActiveRecord::RecordNotFound => e
      Result.new(success?: false, errors: [ {
        field: "products",
        message: e.message
      } ])
    end
  end
end
