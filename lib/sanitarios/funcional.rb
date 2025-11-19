require_relative "quirofano"

module Sanitarios
    # Clase que representa un quirófano funcional
    # Hereda de Quirofano
    #
    # @attr_reader [String] tipo_invasion Tipo de invasión de la cirugía
    # @attr_reader [String] tipo_anestesia Tipo de anestesia usada
    class Funcional < Quirofano
        attr_reader :tipo_invasion, :tipo_anestesia

        # Inicializa un quirófano funcional
        #
        # @param id [Integer] Identificador del quirófano
        # @param estado [String] Estado del quirófano
        # @param equipo_medico [Array<String>] Personal asignado al quirófano
        # @param tipo_invasion [String] Tipo de invasión de la cirugía
        # @param tipo_anestesia [String] Tipo de anestesia usada
        # @raise [TypeError] si alguno de los parámetros no tiene el tipo esperado
        def initialize(id, estado, equipo_medico, tipo_invasion, tipo_anestesia)
            super(id, estado, equipo_medico)
            raise TypeError, "tipo_invasion debe ser un String" unless String === tipo_invasion
            raise TypeError, "tipo_anestesia debe ser un String" unless String === tipo_anestesia

            @tipo_invasion = tipo_invasion
            @tipo_anestesia = tipo_anestesia
        end

        # Devuelve la representación en cadena del quirófano
        #
        # @return [String] Información completa del quirófano
        def to_s
            salida = super
            salida += "Tipo de invasión: #{@tipo_invasion}\n"
            salida += "Tipo de anestesia: #{@tipo_anestesia}\n"
            salida
        end

        # Compara igualdad con otro objeto
        #
        # @param other [Object] Otro objeto a comparar
        # @return [Boolean] true si son iguales, false en caso contrario
        def ==(other)
            if (!(Funcional === other))
                super
            else
                super && @tipo_invasion == other.tipo_invasion && @tipo_anestesia == other.tipo_anestesia
            end
        end
    end
end
