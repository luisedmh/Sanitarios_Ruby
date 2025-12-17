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
require_relative "sanitarios/dslquirurgico.rb"

module Sanitarios
  	class Error < StandardError; end

   	# Calcula el número total de quirófanos de un conjunto de servicios
    #
    # @param servicios [Array<ServicioQuirurgico>] Array de servicios quirúrgicos
    # @return [Integer] Número total de quirófanos
    # @raise [TypeError] si servicios no es un Array
   	def self.total_quirofanos_servicios(servicios)
        raise TypeError, "servicios debe ser un Array" unless Array === servicios
        
        total = 0
        i = 0
        while servicios[i] != nil
            if ServicioQuirurgico === servicios[i]
                total += servicios[i].numero_quirofanos
            end
            i += 1
        end
        total
    end

    # Calcula la cantidad total de personal de un conjunto de servicios
    #
    # @param servicios [Array<ServicioQuirurgico>] Array de servicios quirúrgicos
    # @return [Integer] Cantidad total de personal
    # @raise [TypeError] si servicios no es un Array
	def self.total_personal_servicios(servicios)
        raise TypeError, "servicios debe ser un Array" unless Array === servicios
        
        total = 0
        i = 0
        while servicios[i] != nil
            servicio = servicios[i]
            if ServicioQuirurgico === servicio
                total += servicio.cantidad_personal
            end
            i += 1
        end
        total
    end

    # Fusiona dos servicios quirúrgicos
    #
    # @param servicio1 [ServicioQuirurgico] Primer servicio a fusionar
    # @param servicio2 [ServicioQuirurgico] Segundo servicio a fusionar
    # @return [ServicioQuirurgico] Nuevo servicio fusionado
    # @raise [TypeError] si alguno de los parámetros no es un ServicioQuirurgico
	def self.fusionar_servicios(servicio1, servicio2)
		raise TypeError, "Ambos parámetros deben ser servicios quirúrgicos" unless ServicioQuirurgico === servicio1 && ServicioQuirurgico === servicio2
		servicio1 + servicio2
	end
end