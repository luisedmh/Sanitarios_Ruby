module Sanitarios
    class Quirofano
        @@cantidad_quirofanos = 0
        
        attr_reader :id, :estado, :equipo_medico

        def initialize(id, estado, equipo_medico)
            raise TypeError, "equipo_medico debe ser un Array" unless equipo_medico.is_a?(Array)

            @id = id
            @estado = estado
            @equipo_medico = equipo_medico

            @@cantidad_quirofanos += 1
        end

        def to_s
            salida = "Quirófano #{@id} - Estado: #{@estado}\nEquipo médico:\n"
            for miembro in @equipo_medico
                salida += "- #{miembro}\n"
            end
            salida
        end

        def self.total_quirofanos
            @@cantidad_quirofanos
        end

        def self.reset_total_quirofanos
            @@cantidad_quirofanos = 0
        end

    end
end
