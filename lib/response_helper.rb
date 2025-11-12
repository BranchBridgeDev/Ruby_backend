# Utility module for standardized API responses
module ResponseHelper
  def self.success(data, message: nil, status: 200)
    {
      success: true,
      data: data,
      message: message,
      timestamp: Time.now.utc.iso8601
    }
  end

  def self.error(message, status: 400, errors: nil)
    {
      success: false,
      error: message,
      errors: errors,
      timestamp: Time.now.utc.iso8601
    }
  end

  def self.paginated(data, page: 1, per_page: 20, total: nil)
    {
      success: true,
      data: data,
      pagination: {
        page: page.to_i,
        per_page: per_page.to_i,
        total: total || data.length,
        total_pages: total ? (total.to_f / per_page.to_i).ceil : 1
      },
      timestamp: Time.now.utc.iso8601
    }
  end
end


