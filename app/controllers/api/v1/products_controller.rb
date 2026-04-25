class Api::V1::ProductsController < Api::V1::BaseController
  before_action :set_product, only: %i[ show update destroy ]

  # GET /products
  def index
    page = params.fetch(:page, 1)
    per_page = params.fetch(:per_page, 20)

    products = Product.order(created_at: :desc)

    if params[:active].present?
      is_active = ActiveModel::Type::Boolean.new.cast(params[:active])
      products = is_active ? products.active : products.inactive
    end

    products = products.page(page).per(per_page)

    pagination_meta = {
      current_page: page,
      per_page: per_page,
      total_pages: products.total_pages,
      total_count: products.total_count
    }

    render_success({ products: products, meta: pagination_meta })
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
    @product.update!(price: product_params[:price])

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
