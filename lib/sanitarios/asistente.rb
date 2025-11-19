require_relative "personal"

module Sanitarios
    # Clase que representa a un asistente quirúrgico
    # Hereda de Personal.
    #
    # @attr_reader [String] especialidad La especialidad del asistente quirúrgico.
    class Asistente < Personal
        attr_reader :especialidad

        # Especialidades válidas para un asistente quirúrgico
        ESPECIALIDADES_VALIDAS = [
            "primer asistente quirurgico",
            "tecnologo quirurgico",
            "enfermero anestesista"
        ]

        # Inicializa un nuevo asistente quirúrgico
        #
        # @param id [Integer] Identificador del personal
        # @param nombre [String] Nombre completo
        # @param turno [String] Turno asignado
        # @param especialidad [String] Especialidad del asistente
        # @raise [TypeError] si alguno de los parámetros no tiene el tipo esperado
        # @raise [ArgumentError] si la especialidad no es válida
        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless String === especialidad
            raise ArgumentError, "especialidad no válida" unless Sanitarios::Utiles.pertenece(especialidad, ESPECIALIDADES_VALIDAS)
            @especialidad = especialidad
        end

        # Devuelve la representación en cadena del asistente quirúrgico
        #
        # @return [String] Información del asistente
        def to_s
            salida = super
            salida += "Especialidad: #{@especialidad}\n"
            salida
        end
        
        # Compara igualdad con otro objeto
        #
        # @param other [Object] Otro objeto a comparar
        # @return [Boolean] true si son iguales, false en caso contrario
        def ==(other)
            if (!(Asistente === other))
                super
            else
                super && @especialidad == other.especialidad
            end
        end
    end
end
