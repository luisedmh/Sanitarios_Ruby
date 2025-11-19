require_relative "personal"

module Sanitarios
    # Clase que representa un anestesiólogo dentro del hospital.
    # Hereda de Personal.
    #
    # @attr_reader [String] especialidad La especialidad del anestesiólogo.
    class Anestesiologo < Personal
        attr_reader :especialidad

        # Especialidades válidas para un anestesiólogo
        ESPECIALIDADES_ANESTESIOLOGO = ["administracion", "monitorizacion"]

        # Inicializa un nuevo anestesiólogo
        #
        # @param id [Integer] Identificador del personal
        # @param nombre [String] Nombre completo
        # @param turno [String] Turno asignado
        # @param especialidad [String] Especialidad del anestesiólogo
        # @raise [TypeError] si alguno de los parámetros no tiene el tipo esperado
        # @raise [ArgumentError] si la especialidad no es válida
        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless String === especialidad
            raise ArgumentError, "Especialidad inválida para Anestesiologo" unless Sanitarios::Utiles.pertenece(especialidad, ESPECIALIDADES_ANESTESIOLOGO)
            @especialidad = especialidad
        end

        # Devuelve la representación en cadena del anestesiólogo
        #
        # @return [String] Información del anestesiólogo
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
            if (!(Anestesiologo === other))
                super
            else
                super && @especialidad == other.especialidad
            end
        end
    end
end
