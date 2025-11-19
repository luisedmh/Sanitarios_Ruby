require_relative "personal"

module Sanitarios
    class Anestesiologo < Personal
        attr_reader :especialidad

        ESPECIALIDADES_ANESTESIOLOGO = ["administracion", "monitorizacion"]

        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless String === especialidad
            raise ArgumentError, "Especialidad inválida para Anestesiologo" unless Sanitarios::Utiles.pertenece(especialidad, ESPECIALIDADES_ANESTESIOLOGO)
            @especialidad = especialidad
        end

        def to_s
            salida = super
            salida += "Especialidad: #{@especialidad}\n"
            salida
        end

        def ==(other)
            if (!(Anestesiologo === other))
                super
            else
                super && @especialidad == other.especialidad
            end
        end
    end
end
