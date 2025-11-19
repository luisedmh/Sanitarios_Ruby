require_relative "personal"

module Sanitarios
    # Clase que representa un cirujano
    # Hereda de Personal
    #
    # @attr_reader [String] especialidad Especialidad del cirujano
    class Cirujano < Personal
        attr_reader :especialidad

        # Inicializa un nuevo cirujano
        #
        # @param id [Integer] Identificador del personal
        # @param nombre [String] Nombre completo
        # @param turno [String] Turno asignado
        # @param especialidad [String] Especialidad del cirujano
        # @raise [TypeError] si alguno de los parámetros no tiene el tipo esperado
        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless String === especialidad
            @especialidad = especialidad
        end

        # Devuelve la representación en cadena del cirujano
        #
        # @return [String] Información completa del cirujano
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
            if (!(Cirujano === other))
                super
            else
                super && @especialidad == other.especialidad
            end
        end
    end
end
