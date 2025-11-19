require_relative "personal"

module Sanitarios
    class Cirujano < Personal
        attr_reader :especialidad

        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless String === especialidad
            @especialidad = especialidad
        end

        def to_s
            salida = super
            salida += "Especialidad: #{@especialidad}\n"
            salida
        end

        def ==(other)
            if (!(Cirujano === other))
                super
            else
                super && @especialidad == other.especialidad
            end
        end
    end
end