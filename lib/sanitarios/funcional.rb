require_relative "quirofano"

module Sanitarios
    class Funcional < Quirofano
        attr_reader :tipo_invasion, :tipo_anestesia

        def initialize(id, estado, equipo_medico, tipo_invasion, tipo_anestesia)
            super(id, estado, equipo_medico)
            raise TypeError, "tipo_invasion debe ser un String" unless String === tipo_invasion
            raise TypeError, "tipo_anestesia debe ser un String" unless String === tipo_anestesia

            @tipo_invasion = tipo_invasion
            @tipo_anestesia = tipo_anestesia
        end

        def to_s
            salida = super
            salida += "Tipo de invasión: #{@tipo_invasion}\n"
            salida += "Tipo de anestesia: #{@tipo_anestesia}\n"
            salida
        end

        def ==(other)
            if (!(Funcional === other))
                super
            else
                super && @tipo_invasion == other.tipo_invasion && @tipo_anestesia == other.tipo_anestesia
            end
        end
    end
end
