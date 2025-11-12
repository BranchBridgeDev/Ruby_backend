# Ruby Backend Project

A simple Ruby backend application built with Sinatra.

## Prerequisites

- Ruby 3.2.0 or higher
- Bundler gem installed (`gem install bundler`)

### Windows Users

**If Ruby is not installed on your system**, please follow the detailed Windows setup guide:
👉 **[See SETUP_WINDOWS.md for complete installation instructions](SETUP_WINDOWS.md)**

Quick steps:
1. Download RubyInstaller from https://rubyinstaller.org/downloads/
2. Install Ruby+Devkit 3.2.x (x64 version)
3. Open a new PowerShell window
4. Run: `gem install bundler`

## Setup Instructions

### Option 1: Using Docker (Recommended)

**Prerequisites:** Docker and Docker Compose installed

1. **Build and start the container:**
   ```bash
   docker-compose up --build
   ```

2. **Run in detached mode (background):**
   ```bash
   docker-compose up -d
   ```

3. **View logs:**
   ```bash
   docker-compose logs -f
   ```

4. **Stop the container:**
   ```bash
   docker-compose down
   ```

The server will start on `http://localhost:4567`

### Option 2: Local Development

1. **Install dependencies:**
   ```bash
   bundle install
   ```

2. **Set up environment variables:**
   ```bash
   cp .env.example .env
   ```
   Edit `.env` file with your configuration if needed.

3. **Run the application:**
   ```bash
   bundle exec rackup
   ```
   
   Or for development with auto-reload:
   ```bash
   bundle exec rerun 'rackup'
   ```

   The server will start on `http://localhost:4567`

## API Endpoints

### Health Check Endpoints

- `GET /` - Basic health check
- `GET /api/v1/health` - Detailed health check with system info

### Example Endpoints

- `GET /api/hello` - Example GET endpoint
- `POST /api/data` - Example POST endpoint

## Project Structure

```
.
├── app/
│   ├── controllers/           # API controllers
│   │   ├── base_controller.rb    # Base controller with helpers
│   │   └── api/
│   │       └── v1/                # API version 1
│   │           └── health_controller.rb
│   └── services/             # Business logic layer
│       └── health_service.rb
├── config/
│   └── routes.rb             # Route configuration
├── lib/
│   └── response_helper.rb    # Standardized response helpers
├── scripts/
│   ├── check_backend.ps1     # PowerShell script to check backend
│   └── check_backend.sh      # Bash script to check backend
├── app.rb                    # Main application file
├── config.ru                 # Rack configuration
├── Gemfile                   # Ruby dependencies
├── Dockerfile                # Docker image configuration
├── docker-compose.yml        # Docker Compose configuration
├── .dockerignore             # Files to exclude from Docker build
├── .env.example              # Environment variables template
└── README.md                 # This file
```

### Architecture

The project follows an **enterprise-level MVC-like structure**:

- **Controllers** (`app/controllers/`): Handle HTTP requests and responses
  - Base controller provides common functionality (error handling, response formatting)
  - Versioned API controllers (`api/v1/`) for API versioning
- **Services** (`app/services/`): Business logic and domain operations
- **Helpers** (`lib/`): Utility modules for common operations
- **Configuration** (`config/`): Application configuration and routing

## Development

- The application uses Sinatra as the web framework
- Puma is used as the web server
- JSON is used for API responses
- Environment variables are managed with dotenv

## Testing

To run tests (when RSpec is set up):
```bash
bundle exec rspec
```

## Docker Commands Reference

```bash
# Build the image
docker-compose build

# Start services
docker-compose up

# Start in background
docker-compose up -d

# Stop services
docker-compose down

# View logs
docker-compose logs -f web

# Execute commands in container
docker-compose exec web bundle exec rake

# Rebuild after Gemfile changes
docker-compose build --no-cache
docker-compose up
```

## Checking if Backend is Listening

### Windows (PowerShell)

```powershell
.\scripts\check_backend.ps1
```

Or check manually:
```powershell
Get-NetTCPConnection -LocalPort 4567
```

### Linux/Mac (Bash)

```bash
chmod +x scripts/check_backend.sh
./scripts/check_backend.sh
```

Or check manually:
```bash
curl http://localhost:4567/api/v1/health
```

### Using Browser

Simply visit: `http://localhost:4567/api/v1/health`

## Creating New Endpoints

To create a new endpoint following the enterprise structure:

1. **Create a Service** (if needed):
   ```ruby
   # app/services/example_service.rb
   module Services
     class ExampleService
       def self.process(data)
         # Business logic here
       end
     end
   end
   ```

2. **Create a Controller**:
   ```ruby
   # app/controllers/api/v1/example_controller.rb
   module Controllers
     module Api
       module V1
         class ExampleController < BaseController
           get '/example' do
             result = Services::ExampleService.process(params)
             success_response(result)
           end
         end
       end
     end
   end
   ```

3. **Register the Route** in `config/routes.rb`:
   ```ruby
   app.use '/api/v1', Controllers::Api::V1::ExampleController
   ```

## Notes

- Make sure to add your `.env` file to `.gitignore` (already included)
- For production, consider using a more robust server configuration
- Database gems are commented out in Gemfile - uncomment if needed
- Docker setup includes volume mounting for development (code changes reflect immediately)
- For production Docker builds, set `RACK_ENV=production` in docker-compose.yml
- All API responses follow a standardized format with `success`, `data`, and `timestamp` fields

