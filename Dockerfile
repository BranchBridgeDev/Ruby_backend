# Use official Ruby image
FROM ruby:3.2-slim

# Install system dependencies
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Install bundler
RUN gem install bundler

# Copy Gemfile first
COPY Gemfile ./

# Install dependencies (this will create/update Gemfile.lock for Linux)
RUN bundle install

# Copy application code
COPY . .

# Expose port
EXPOSE 4567

# Set environment variables
ENV RACK_ENV=production
ENV PORT=4567

# Start the server
CMD ["bundle", "exec", "rackup", "-o", "0.0.0.0", "-p", "4567"]


