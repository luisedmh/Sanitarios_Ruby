# frozen_string_literal: true

require_relative "lib/sanitarios/version"

Gem::Specification.new do |spec|
  spec.name          = "sanitarios"
  spec.version       = Sanitarios::VERSION
  spec.authors       = ["Luis Eduardo Martín Hernández"]
  spec.email         = ["alu0101631134@ull.edu.es"]

  spec.summary       = "DSL interno en Ruby para la gestión de servicios quirúrgicos."
  spec.description   = <<~DESC
    Gema Ruby que implementa un Lenguaje de Dominio Específico (DSL) interno
    para la gestión de servicios sanitarios, centrado en los servicios de atención
    quirúrgica. Permite modelar quirófanos, personal y recursos hospitalarios.
  DESC

  spec.homepage      = "https://github.com/ULL-ESIT-LPP-2526/07-dsl-luis-martin-alu0101631134.git"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["homepage_uri"]    = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"]   = spec.homepage

  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) || f.start_with?(*%w[bin/ Gemfile .gitignore .github/])
    end
  end

  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Dependencias de desarrollo 
  spec.add_development_dependency "test-unit"
  spec.add_development_dependency "yard"
  spec.add_development_dependency "guard"
  spec.add_development_dependency "guard-bundler"
  spec.add_development_dependency "guard-test"

end
