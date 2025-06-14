source "https://rubygems.org"

gem "rails", "~> 8.0.2"
gem "propshaft"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "jbuilder"

# ✅ Add JWT authentication
gem "jwt"
gem "rack-cors"
gem "active_model_serializers"

# ✅ For secure password hashing (used in has_secure_password)
gem "bcrypt", "~> 3.1.7"

# ✅ Sidekiq for background jobs
gem "redis"
gem "sidekiq"
gem "sidekiq-scheduler"
gem "sidekiq-cron", require: 'sidekiq/cron/job'

# ✅ Optional: Image processing for uploads (uncomment if needed)
gem "image_processing", "~> 1.2"

gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false
gem "dotenv-rails"
gem "devise"

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
  gem "foreman"
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
end

# Only needed for Windows environments
gem "tzinfo-data", platforms: %i[windows jruby]
