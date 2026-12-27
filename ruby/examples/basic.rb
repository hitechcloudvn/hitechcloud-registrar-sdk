# frozen_string_literal: true

# Credentials come from HITECHCLOUD_REGISTRAR_KEY.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/registrar"

client = HiTechCloudRegistrar::Client.new
begin
  puts client.system.health.inspect
rescue HiTechCloudRegistrar::Error => e
  warn "#{e.class}: #{e.message}"
end
