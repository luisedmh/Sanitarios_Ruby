require_relative "quirofano"

module Sanitarios
    # Clase que representa un quirófano de bioseguridad
    # Hereda de Quirofano
    #
    # @attr_reader [String] nivel_iso Nivel de ISO del quirófano
    # @attr_reader [String] complejidad_cirugia Nivel de complejidad de la cirugía
    class Bioseguridad < Quirofano
        attr_reader :nivel_iso, :complejidad_cirugia

        # Inicializa un quirófano de bioseguridad
        #
        # @param id [Integer] Identificador del quirófano
        # @param estado [String] Estado del quirófano
        # @param equipo_medico [Array<String>] Personal asignado al quirófano
        # @param nivel_iso [String] Nivel ISO del quirófano
        # @param complejidad_cirugia [String] Complejidad de la cirugía
        # @raise [TypeError] si alguno de los parámetros no tiene el tipo esperado
        def initialize(id, estado, equipo_medico, nivel_iso, complejidad_cirugia)
            super(id, estado, equipo_medico)
            raise TypeError, "nivel_iso debe ser un String" unless String === nivel_iso
            raise TypeError, "complejidad_cirugia debe ser un String" unless String === complejidad_cirugia

            @nivel_iso = nivel_iso
            @complejidad_cirugia = complejidad_cirugia
        end

        # Devuelve la representación en cadena del quirófano
        #
        # @return [String] Información completa del quirófano
        def to_s
            salida = super
            salida += "Nivel ISO: #{@nivel_iso}\n"
            salida += "Complejidad de cirugía: #{@complejidad_cirugia}\n"
            salida
        end

        # Compara igualdad con otro objeto
        #
        # @param other [Object] Otro objeto a comparar
        # @return [Boolean] true si son iguales, false en caso contrario
        def ==(other)
            if (!(Bioseguridad === other))
                super
            else
                super && @nivel_iso == other.nivel_iso && @complejidad_cirugia == other.complejidad_cirugia
            end
        end
    end
end
