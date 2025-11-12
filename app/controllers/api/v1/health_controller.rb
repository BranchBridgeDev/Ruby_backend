require_relative '../../base_controller'
require_relative '../../../services/health_service'

module Controllers
  module Api
    module V1
      class HealthController < BaseController
        # GET /api/v1/health
        get '/health' do
          health_data = Services::HealthService.check
          success_response(health_data, status: 200)
        end
      end
    end
  end
end

