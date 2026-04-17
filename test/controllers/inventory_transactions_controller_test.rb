require "test_helper"

class InventoryTransactionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @inventory_transaction = inventory_transactions(:one)
  end

  test "should get index" do
    get inventory_transactions_url, as: :json
    assert_response :success
  end

  test "should create inventory_transaction" do
    assert_difference("InventoryTransaction.count") do
      post inventory_transactions_url, params: { inventory_transaction: {} }, as: :json
    end

    assert_response :created
  end

  test "should show inventory_transaction" do
    get inventory_transaction_url(@inventory_transaction), as: :json
    assert_response :success
  end

  test "should update inventory_transaction" do
    patch inventory_transaction_url(@inventory_transaction), params: { inventory_transaction: {} }, as: :json
    assert_response :success
  end

  test "should destroy inventory_transaction" do
    assert_difference("InventoryTransaction.count", -1) do
      delete inventory_transaction_url(@inventory_transaction), as: :json
    end

    assert_response :no_content
  end
end
