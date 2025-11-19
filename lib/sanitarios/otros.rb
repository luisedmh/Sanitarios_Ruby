require_relative "personal"

module Sanitarios
    # Clase que representa a otros miembros del equipo quirúrgico
    # Hereda de Personal
    #
    # @attr_reader [String] especialidad Especialidad del miembro del equipo
    class Otros < Personal
        attr_reader :especialidad

        ESPECIALIDADES_VALIDAS = [
            "enfermero cirulante",
            "residente",
            "estudiante"
        ]

        # Inicializa un miembro del equipo "Otros"
        #
        # @param id [Integer] Identificador del personal
        # @param nombre [String] Nombre completo
        # @param turno [String] Turno asignado
        # @param especialidad [String] Especialidad del miembro
        # @raise [TypeError] si especialidad no es String
        # @raise [ArgumentError] si especialidad no es válida
        def initialize(id, nombre, turno, especialidad)
            super(id, nombre, turno)
            raise TypeError, "especialidad debe ser un String" unless String === especialidad
            raise ArgumentError, "especialidad no válida" unless Sanitarios::Utiles.pertenece(especialidad, ESPECIALIDADES_VALIDAS)
            @especialidad = especialidad
        end

        # Devuelve la representación en cadena
        #
        # @return [String] Información completa del miembro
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
            if (!(Otros === other))
                super
            else
                super && @especialidad == other.especialidad
            end
        end
    end
end
