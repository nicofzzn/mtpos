class Api::V1::OrdersController < Api::V1::BaseController
  # GET /orders
  def index
    page = params.fetch(:page, 1)
    per_page = params.fetch(:per_page, 20)

    @orders = Order.order(created_at: :desc).page(page).per(per_page)

    pagination_meta = {
      current_page: page,
      per_page: per_page,
      total_pages: @orders.total_pages,
      total_count: @orders.total_count
    }

    render_success({ orders: @orders, meta: pagination_meta })
  end

  # GET /orders/1
  def show
    order = Order.find(params.expect(:id))
    items = order.order_items.includes(:product)

    render_success({ order: {
      **order.as_json,
      items: items.map { |item| { product: item.product.as_json(only: [ :id, :name, :sku ]), quantity: item.quantity, subtotal: item.subtotal, unit_price: item.unit_price } }
    } })
  end

  # POST /orders
  def create
    order_params = params.expect(order: [ :payment_method, items: [ [ :product_id, :quantity ] ] ])

    result = ProcessOrderService.call(order_params, current_user)

    if result.success?
      render_success({ order: result.data }, :created)
    else
      render_error("order_error", "Order Processing Failed", result.errors, :unprocessable_entity)
    end
  end
end
