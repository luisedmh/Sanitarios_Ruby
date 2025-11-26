# frozen_string_literal: true

require_relative "sanitarios/version"
require_relative "sanitarios/constantes"
require_relative "sanitarios/servicio_quirurgico"
require_relative "sanitarios/utiles.rb"
require_relative "sanitarios/quirofano.rb"
require_relative "sanitarios/funcional.rb"
require_relative "sanitarios/bioseguridad.rb"
require_relative "sanitarios/personal.rb"
require_relative "sanitarios/cirujano.rb"
require_relative "sanitarios/anestesiologo.rb"
require_relative "sanitarios/asistente.rb"
require_relative "sanitarios/otros.rb"
require_relative "sanitarios/cirugia_menor.rb"
require_relative "sanitarios/cirugia_mayor.rb"

module Sanitarios
  class Error < StandardError; end
  # Your code goes here...
end
