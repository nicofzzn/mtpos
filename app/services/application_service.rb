class ApplicationService
  Result = Struct.new(:success?, :errors, :data, keyword_init: true)

  def self.format_errors(record)
    record.errors.map do |error|
      { field: error.attribute, message: error.message }
    end
  end
end
