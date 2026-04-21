class ProductCreationService < ApplicationService
  def self.call(params, user)
    ActiveRecord::Base.transaction do
      product_data = params.except(:initial_stock)
      product = Product.create!(product_data)

      if params[:initial_stock].to_i > 0
        product.inventory_transactions.create!(
          user: user,
          transaction_type: InventoryTransaction.transaction_types[:initial_stock],
          quantity: params[:initial_stock].to_i,
          notes: "Initial Stock"
        )
      end

      Result.new(success?: true, data: { product: product })
    end
  end
end
