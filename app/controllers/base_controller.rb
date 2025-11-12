require 'sinatra/base'
require 'json'

module Controllers
  class BaseController < Sinatra::Base
    # Set JSON as default content type
    before do
      content_type :json
    end

    # Helper method for successful responses
    def success_response(data, status: 200, message: nil)
      response = { success: true, data: data }
      response[:message] = message if message
      status status
      response.to_json
    end

    # Helper method for error responses
    def error_response(message, status: 400, errors: nil)
      response = { success: false, error: message }
      response[:errors] = errors if errors
      status status
      response.to_json
    end

    # Helper method for pagination
    def paginated_response(data, page: 1, per_page: 20, total: nil)
      {
        success: true,
        data: data,
        pagination: {
          page: page.to_i,
          per_page: per_page.to_i,
          total: total || data.length
        }
      }.to_json
    end

    # Parse JSON request body
    def parsed_body
      return {} if request.body.size.zero?
      
      request.body.rewind
      JSON.parse(request.body.read)
    rescue JSON::ParserError => e
      error_response("Invalid JSON: #{e.message}", status: 400)
    end

    # Validate required parameters
    def validate_params(required_params, params_hash)
      missing = required_params - params_hash.keys
      return nil if missing.empty?
      
      error_response("Missing required parameters: #{missing.join(', ')}", status: 400)
    end
  end
end


