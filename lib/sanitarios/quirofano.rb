module Sanitarios
    class Quirofano
        attr_reader :id, :estado, :equipo_medico

        def initialize(id, estado, equipo_medico)
            raise TypeError, "equipo_medico debe ser un Array" unless equipo_medico.is_a?(Array)

            @id = id
            @estado = estado
            @equipo_medico = equipo_medico
        end

        def to_s
            salida = "Quirófano #{@id} - Estado: #{@estado}\nEquipo médico:\n"
            for miembro in @equipo_medico
                salida += "- #{miembro}\n"
            end
            salida
        end
    end
end
