require 'redis'

$redis = if Rails.env.test?
  Redis.new(url: ENV.fetch('TEST_REDIS_URL'))
else
  Redis.new(**Rails.application.config_for(:redis).to_h)
end
