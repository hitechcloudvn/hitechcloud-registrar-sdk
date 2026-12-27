# hitechcloud-registrar (Ruby)

Official Ruby SDK for HiTechCloud Registrar. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-registrar", git: "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/registrar"

client = HiTechCloudRegistrar::Client.new # reads HITECHCLOUD_REGISTRAR_URL, HITECHCLOUD_REGISTRAR_KEY
```

Errors inherit from `HiTechCloudRegistrar::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
