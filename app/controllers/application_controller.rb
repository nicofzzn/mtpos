class ApplicationController < ActionController::API
  rescue_from StandardError, with: :render_internal_server_error
  rescue_from ActiveRecord::RecordInvalid, with: :render_validation_error
  rescue_from ActionController::ParameterMissing, with: :render_parameter_missing
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found


  def route_not_found
    render_error("route_not_found", "The requested endpoint does not exist.", [], :not_found)
  end

  private

  def render_success(data, status = :ok, meta = {})
    response = { data: data }
    response[:meta] = meta unless meta.empty?

    render json: response, status: status
  end

  def render_error(code, message, details = [], status = :bad_request)
    error_payload = {
      code: code,
      message: message
    }
    error_payload[:details] = details if details.present?

    render json: { error: error_payload }, status: status
  end

  def render_validation_error(exception)
    structured_errors = exception.record.errors.map do |error|
      { field: error.attribute, message: error.message }
    end

    render_error("validation_error", "Validation Failed", structured_errors, :unprocessable_entity)
  end

  def render_parameter_missing(exception)
    # exception.param returns the name of the missing key (e.g., :product)
    # exception.message returns "param is missing or the value is empty: product"

    render_error("invalid_parameter", "Invalid Parameter", exception.message, :bad_request)
  end

  def render_not_found(exception)
    render_error("record_not_found", "Record Not Found", exception.message, :not_found)
  end

  def render_internal_server_error(exception)
    # 1. LOG THE ERROR! (If you don't do this, you will never know what broke)
    Rails.logger.error("\n🔥 500 INTERNAL SERVER ERROR: #{exception.message}\n")
    Rails.logger.error(exception.backtrace.join("\n"))

    # Optional: Send to an error tracking service like Sentry or Datadog here
    # Sentry.capture_exception(exception)

    # 2. Return a clean JSON response to the React frontend
    render_error("internal_server_error", "Something went wrong on our end. Our engineering team has been notified.", [], :internal_server_error)
  end
end
