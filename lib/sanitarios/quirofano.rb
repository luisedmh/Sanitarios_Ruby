module Sanitarios
    class Quirofano
        @@cantidad_quirofanos = 0
        
        attr_reader :id, :estado, :equipo_medico

        def initialize(id, estado, equipo_medico)
            raise TypeError, "id debe ser un entero" unless Integer === id
            raise TypeError, "estado debe ser un String" unless String === estado
            raise TypeError, "equipo_medico debe ser un Array" unless Array === equipo_medico

            @id = id
            @estado = estado
            @equipo_medico = equipo_medico

            @@cantidad_quirofanos += 1
        end

        def to_s
            salida = "Quirófano #{@id} - Estado: #{@estado}\nEquipo médico:\n"
            i = 0
            while @equipo_medico[i] != nil
                salida += "- #{@equipo_medico[i]}\n"
                i += 1
            end
            salida
        end

        def self.total_quirofanos
            @@cantidad_quirofanos
        end

        def self.reset_total_quirofanos
            @@cantidad_quirofanos = 0
        end

        def ==(other)
            @id == other.id && @estado == other.estado && @equipo_medico == other.equipo_medico
        end
    end
end
