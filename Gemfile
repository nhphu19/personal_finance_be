source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby '3.4.7'

# Rails framework
gem 'rails', '~> 8.0'
# Use postgresql as the database for Active Record
gem 'pg', '>= 0.18', '< 2.0'
# Use Puma as the app server
gem 'puma', '~> 7.0'
# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '>= 1.1.0', require: false
# Use ActiveModel has_secure_password
gem 'bcrypt', '~> 3.1.7'
# CORS support
gem 'rack-cors'
# JWT for authentication
gem 'jwt', '~> 1.5.4'
# Pagination
gem 'kaminari'
# Environment variables
gem 'dotenv-rails'
# JSON API builder
gem 'jbuilder'
# Command pattern for service objects
gem 'simple_command'

gem 'dotenv'

group :development, :test do
  # Call 'byebug' anywhere in the code to stop execution and get a debugger console
  gem 'byebug', platforms: %i[mri mingw x64_mingw]
  # Testing framework
  gem 'factory_bot_rails'
  gem 'rspec-rails'
  # Testing utilities
  gem 'shoulda-matchers'
  gem 'simplecov', require: false
  gem 'webmock'
end

group :development do
  # Access an interactive console on exception pages or by calling 'console' anywhere in the code.
  gem 'listen', '>= 3.8.0'
  gem 'web-console', '>= 3.3.0'
  # Spring speeds up development by keeping your application running in the background
  gem 'spring', '~> 4.1'
  gem 'spring-watcher-listen'
  # Development utilities
  gem 'annotate'
  gem 'awesome_print'
  gem 'better_errors'
  gem 'binding_of_caller'
  gem 'pry'
  gem 'rubocop'
end

group :test do
  gem 'database_cleaner'
end
