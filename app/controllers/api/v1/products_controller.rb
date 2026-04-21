class Api::V1::ProductsController < Api::V1::BaseController
  before_action :set_product, only: %i[ show update destroy ]

  # GET /products
  def index
    @products = Product.all

    render_success({ products: @products })
  end

  # GET /products/1
  def show
    render_success({ product: @product })
  end

  # POST /products
  def create
    result = ProductCreationService.call(product_params, current_user)

    render_success(result.data, :created)
  end

  # PATCH/PUT /products/1
  def update
    @product.update!(product_params)

    render_success({ product: @product })
  end

  # DELETE /products/1
  def destroy
    @product.destroy!
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_product
      @product = Product.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def product_params
      params.expect(product: [ :name, :sku, :price, :track_inventory, :initial_stock ])
    end
end
