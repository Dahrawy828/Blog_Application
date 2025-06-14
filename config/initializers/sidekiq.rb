require 'sidekiq'
require 'sidekiq-scheduler'

Sidekiq.configure_server do |config|
  schedule_file = "config/sidekiq_schedule.yml"

  if File.exist?(schedule_file) && Sidekiq.server?
    Sidekiq::Scheduler.dynamic = false
    Sidekiq.schedule = YAML.load_file(schedule_file)
    Sidekiq::Scheduler.reload_schedule!
  end
end

Sidekiq.configure_client do |config|
  # client-side config, usually blank
end
