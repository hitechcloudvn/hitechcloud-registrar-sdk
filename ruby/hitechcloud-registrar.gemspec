# frozen_string_literal: true

require_relative "lib/hitechcloud/registrar/version"

Gem::Specification.new do |spec|
  spec.name = "hitechcloud-registrar"
  spec.version = HiTechCloudRegistrar::VERSION
  spec.authors = ["HiTechCloud"]
  spec.summary = "Official Ruby SDK for HiTechCloud Registrar"
  spec.description = "Ruby client for HiTechCloud Registrar with request signing, retries and typed errors."
  spec.homepage = "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "source_code_uri" => "https://github.com/hitechcloudvn/hitechcloud-registrar-sdk",
    "documentation_uri" => "https://developers.hitechcloud.vn/sdk",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]
end
