class Api::V1::OrdersController < Api::V1::BaseController
  # GET /orders
  def index
    orders = Order.all

    render_success({ orders: orders })
  end

  # GET /orders/1
  def show
    order = Order.find(params.expect(:id))

    render_success({ order: order })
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
