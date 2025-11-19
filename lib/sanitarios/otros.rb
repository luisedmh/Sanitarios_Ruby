require_relative "personal"

module Sanitarios
    class Otros < Personal
        attr_reader :especialidad

        ESPECIALIDADES_VALIDAS = [
            "enfermero cirulante",
            "residente",
            "estudiante"
        ]

        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless String === especialidad
            raise ArgumentError, "especialidad no válida" unless Sanitarios::Utiles.pertenece(especialidad, ESPECIALIDADES_VALIDAS)
            @especialidad = especialidad
        end

        def to_s
            salida = super
            salida += "Especialidad: #{@especialidad}\n"
            salida
        end

        def ==(other)
            if (!(Otros === other))
                super
            else
                super && @especialidad == other.especialidad
            end
        end
    end
end
