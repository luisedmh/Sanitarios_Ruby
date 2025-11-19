require_relative "personal"

module Sanitarios
    class Anestesiologo < Personal
        attr_reader :especialidad

        ESPECIALIDADES_ANESTESIOLOGO = ["administracion", "monitorizacion"]

        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless especialidad.is_a?(String)
            raise ArgumentError, "Especialidad inválida para Anestesiologo" unless ESPECIALIDADES_ANESTESIOLOGO.include?(especialidad)
            @especialidad = especialidad
        end

        def to_s
            salida = super
            salida += "Especialidad: #{@especialidad}\n"
            salida
        end
    end
end
