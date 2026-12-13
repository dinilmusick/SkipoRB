Gem::Specification.new do |spec|
  spec.name          = "ultrst-armada-skiporb"
  spec.version       = "0.1.0"
  spec.authors       = ["dinilmusick"]
  spec.summary       = "Skipo application builder and composition engine for Ruby (ULTRST-Armada)"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.2"
  spec.files         = Dir["lib/**/*.rb"]
  spec.require_paths = ["lib"]
  spec.add_dependency "ultrst-armada-gutrb", ">= 0.1.0"
  spec.add_dependency "ultrst-armada-krnlrb", ">= 0.1.0"
  spec.add_dependency "ultrst-armada-frnlrb", ">= 0.1.0"
  spec.add_dependency "ultrst-armada-kloksrb", ">= 0.1.0"
  spec.add_dependency "ultrst-armada-floksrb", ">= 0.1.0"
end
