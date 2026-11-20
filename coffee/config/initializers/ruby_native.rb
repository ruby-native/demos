RubyNative.configure { |config| config.iap_enabled = true }

# Daily Grind Pro is a test surface for the in-app purchase flow, so events are logged, not stored.
RubyNative.on_subscription_change do |event|
  Rails.logger.info "[Daily Grind Pro] #{event.type} (#{event.status}) #{event.product_id} " \
    "for user #{event.owner_token}, one_time=#{event.one_time?}, expires=#{event.expires_date.inspect}"
end
