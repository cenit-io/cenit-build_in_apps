require_relative 'lib/cenit/build_in_apps/version'

Gem::Specification.new do |spec|
  spec.name          = "cenit-build_in_apps"
  spec.version       = Cenit::BuildInApps.version
  spec.authors       = ["Maikel Arcia"]
  spec.email         = ["mac@cenit.io"]

  spec.summary       = %q{Support for Cenit Build-In Apps.}
  spec.description   = %q{Basic functionality to create a build-in app for Cenit.}
  spec.homepage      = "https://cenit.io"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.files = Dir.chdir(File.expand_path(__dir__)) do
    `git ls-files -z`.split("\x0").reject { |f| f.match(%r{^(test|spec|features)/}) }
  end
  spec.require_paths = ["lib"]

  spec.add_runtime_dependency "rails", ">= 7.1", "< 7.2"
end
