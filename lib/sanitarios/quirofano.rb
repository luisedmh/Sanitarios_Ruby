module Sanitarios
    # Clase base que representa un quirófano
    #
    # @attr_reader [Integer] id Identificador del quirófano
    # @attr_reader [String] estado Estado del quirófano
    # @attr_reader [Array<String>] equipo_medico Personal asignado
    class Quirofano
        include Comparable

        @@cantidad_quirofanos = 0
        
        attr_reader :id, :estado, :equipo_medico

        # Inicializa un quirófano
        #
        # @param id [Integer] Identificador
        # @param estado [String] Estado
        # @param equipo_medico [Array<String>] Personal
        # @raise [TypeError] si algún parámetro no es del tipo esperado
        def initialize(id, estado, equipo_medico)
            raise TypeError, "id debe ser un entero" unless Integer === id
            raise TypeError, "estado debe ser un String" unless String === estado
            raise TypeError, "equipo_medico debe ser un Array" unless Array === equipo_medico

            @id = id
            @estado = estado
            @equipo_medico = equipo_medico

            @@cantidad_quirofanos += 1
        end

        # Devuelve la representación en cadena
        #
        # @return [String] Información completa del quirófano
        def to_s
            salida = "Quirófano #{@id} - Estado: #{@estado}\nEquipo médico:\n"
            i = 0
            while @equipo_medico[i] != nil
                salida += "- #{@equipo_medico[i]}\n"
                i += 1
            end
            salida
        end

        # Total de quirófanos instanciados
        #
        # @return [Integer]
        def self.total_quirofanos
            @@cantidad_quirofanos
        end

        # Resetea el contador de quirófanos
        def self.reset_total_quirofanos
            @@cantidad_quirofanos = 0
        end

        # Compara igualdad con otro objeto
        #
        # @param other [Object] Otro objeto a comparar
        # @return [Boolean] true si son iguales, false en caso contrario
        def ==(other)
            return false unless other != nil
            @id == other.id && @estado == other.estado && @equipo_medico == other.equipo_medico
        end


        def equipo_medico=(nuevo_equipo)
            raise TypeError, "equipo_medico debe ser un Array" unless Array === nuevo_equipo
            @equipo_medico = nuevo_equipo
        end

        def agregar_equipo(elemento)
            raise TypeError, "elemento debe ser un String" unless String === elemento
            @equipo_medico << elemento
        end
        
        def crear_equipo_medico(equipo)
            raise TypeError, "equipo debe ser un Array" unless Array === equipo
            @equipo_medico = equipo
        end

        def <=>(other)
            return nil unless Quirofano === other
            Utiles::contar(@equipo_medico) <=> Utiles::contar(other.equipo_medico)
        end
    end
end
