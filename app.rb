require 'sinatra/base'
require 'json'
require 'dotenv/load'

# Load application files
require_relative 'lib/response_helper'
require_relative 'app/services/health_service'
require_relative 'app/controllers/base_controller'
require_relative 'app/controllers/api/v1/health_controller'
require_relative 'config/routes'

class App < Sinatra::Base
  configure do
    set :port, ENV.fetch('PORT', 4567)
    set :bind, '0.0.0.0'
    set :show_exceptions, false
    set :raise_errors, false
  end

  # Register routes
  register Routes

  # Enable CORS (if needed for frontend)
  before do
    response.headers['Access-Control-Allow-Origin'] = '*'
    response.headers['Access-Control-Allow-Methods'] = 'GET, POST, PUT, DELETE, OPTIONS, PATCH'
    response.headers['Access-Control-Allow-Headers'] = 'Content-Type, Authorization, X-Requested-With'
  end

  # Handle OPTIONS requests for CORS
  options '*' do
    response.headers['Allow'] = 'HEAD,GET,PUT,POST,DELETE,OPTIONS,PATCH'
    response.headers['Access-Control-Allow-Headers'] = 'X-Requested-With, X-HTTP-Method-Override, Content-Type, Cache-Control, Accept, Authorization'
    200
  end

  # Root endpoint - simple health check
  get '/' do
    content_type :json
    ResponseHelper.success(
      {
        status: 'ok',
        message: 'Ruby backend is running!',
        version: '1.0.0',
        endpoints: {
          health: '/api/v1/health'
        }
      },
      message: 'Welcome to Ruby Backend API'
    ).to_json
  end

  # Legacy endpoints (for backward compatibility)
  get '/api/hello' do
    content_type :json
    ResponseHelper.success({ message: 'Hello from Ruby backend!' }).to_json
  end

  post '/api/data' do
    content_type :json
    request.body.rewind
    begin
      data = JSON.parse(request.body.read)
      ResponseHelper.success(
        { received: data },
        message: 'Data received successfully'
      ).to_json
    rescue JSON::ParserError => e
      status 400
      ResponseHelper.error("Invalid JSON: #{e.message}", status: 400).to_json
    end
  end

  # Global error handlers
  not_found do
    content_type :json
    status 404
    ResponseHelper.error('Resource not found', status: 404).to_json
  end

  error do
    content_type :json
    status 500
    error_message = settings.show_exceptions? ? env['sinatra.error'].message : 'Internal server error'
    ResponseHelper.error(error_message, status: 500).to_json
  end
end
