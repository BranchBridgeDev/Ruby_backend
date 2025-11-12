# Route configuration for API versioning
module Routes
  def self.registered(app)
    # API v1 routes - define directly in main app
    app.get '/api/v1/health' do
      # HealthService is already required in app.rb
      health_data = Services::HealthService.check
      content_type :json
      { success: true, data: health_data }.to_json
    end
  end
end


