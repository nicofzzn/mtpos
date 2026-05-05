require "test_helper"

class ProcessOrderServiceTest < ActiveSupport::TestCase
  test "successfully process valid order and deducts stock" do
    user = users(:one)
    product = products(:one)
    ActsAsTenant.current_tenant = user.account

    order_params = {
      payment_method: "cash",
      items: [
        {
          product_id: product.id,
          quantity: 2
        }
      ]
    }

    result = ProcessOrderService.call(order_params, user)

    assert result.success?

    order = result.data
    assert_equal "completed", order.status
    assert_equal 30000, order.total_amount # 15000 * 2

    product.reload
    assert_equal 98, product.current_stock
  end

  test "invalid order when product is not found" do
    user = users(:one)
    ActsAsTenant.current_tenant = user.account

    order_params = {
      payment_method: "cash",
      items: [
        {
          product_id: 999,
          quantity: 2
        }
      ]
    }

    result = ProcessOrderService.call(order_params, user)

    assert_not result.success?
  end
end
