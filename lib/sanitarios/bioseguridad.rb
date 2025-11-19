require_relative "quirofano"

module Sanitarios
    class Bioseguridad < Quirofano
        attr_reader :nivel_iso, :complejidad_cirugia

        def initialize(id, estado, equipo_medico, nivel_iso, complejidad_cirugia)
            super(id, estado, equipo_medico)
            raise TypeError, "nivel_iso debe ser un String" unless String === nivel_iso
            raise TypeError, "complejidad_cirugia debe ser un String" unless String === complejidad_cirugia

            @nivel_iso = nivel_iso
            @complejidad_cirugia = complejidad_cirugia
        end

        def to_s
            salida = super
            salida += "Nivel ISO: #{@nivel_iso}\n"
            salida += "Complejidad de cirugía: #{@complejidad_cirugia}\n"
            salida
        end

        def ==(other)
            if (!(Bioseguridad === other))
                super
            else
                super && @nivel_iso == other.nivel_iso && @complejidad_cirugia == other.complejidad_cirugia
            end
        end
    end
end
