require_relative "utiles"

module Sanitarios
    # Clase que representa un servicio quirúrgico
    #
    # @attr_reader [Integer] id Identificador
    # @attr_reader [String] nombre Nombre del servicio
    # @attr_reader [Array<Quirofano>] quirofanos Quirófanos del servicio
    # @attr_reader [Array<Personal>] personal Personal del servicio
    class ServicioQuirurgico
        include Comparable
        attr_reader :id, :nombre, :quirofanos, :personal, :precio_uso

        @@total_quirofanos = 0
        @@total_personal = 0

        # Inicializa un servicio quirúrgico
        #
        # @param id [Integer] Identificador
        # @param nombre [String] Nombre del servicio
        # @param quirofanos [Array<Quirofano>] Quirófanos
        # @param personal [Array<Personal>] Personal
        # @raise [TypeError] si algún parámetro no es del tipo esperado
        # @raise [ArgumentError] si el servicio no es válido
        def initialize(id, nombre, quirofanos = [], personal = [], precio_uso)
            raise TypeError, "id debe ser un entero" unless Integer === id
            raise TypeError, "nombre debe ser un String" unless String === nombre
            raise TypeError, "quirofanos debe ser un Array" unless Array === quirofanos
            raise TypeError, "personal debe ser un Array" unless Array === personal
            
            @id = id
            @nombre = nombre
            @quirofanos = quirofanos
            @personal = personal
            @precio_uso = precio_uso

            @@total_quirofanos += Sanitarios::Utiles.contar(@quirofanos)
            @@total_personal += Sanitarios::Utiles.contar(@personal)
        end

        # Devuelve la representación en cadena
        #
        # @return [String] Información completa del servicio
        def to_s
            resultado = "ServicioQuirurgico: #{@nombre}, id=#{@id}\n"
            
            resultado += "Quirofanos:\n"
            i = 0
            while @quirofanos[i] != nil
                resultado += "- #{@quirofanos[i]}\n"
                i += 1
            end

            resultado += "Personal:\n"
            j = 0
            while @personal[j] != nil
                resultado += "- #{@personal[j]}\n"
                j += 1
            end

            resultado += "Precio de uso: #{@precio_uso}"
            resultado
        end

        # Cantidad de quirófanos en el servicio
        #
        # @return [Integer]
        def numero_quirofanos
            Sanitarios::Utiles.contar(@quirofanos)
        end

        # Cantidad de personal en el servicio
        #
        # @return [Integer]
        def cantidad_personal
            Sanitarios::Utiles.contar(@personal)
        end

        # Total de quirófanos de todos los servicios
        #
        # @return [Integer]
        def self.total_quirofanos
            @@total_quirofanos
        end

        # Total de personal de todos los servicios
        #
        # @return [Integer]
        def self.total_personal
            @@total_personal
        end

        # Resetea los contadores globales
        def self.reset_totales
            @@total_quirofanos = 0
            @@total_personal = 0
        end

        # Compara igualdad con otro objeto
        #
        # @param other [Object] Otro objeto a comparar
        # @return [Boolean] true si son iguales, false en caso contrario
        def ==(other)
            return false unless other != nil
            @id == other.id && @nombre == other.nombre && @quirofanos == other.quirofanos && @personal == other.personal && @precio_uso == other.precio_uso
        end

        # Método público de ejemplo
        def metodo_inutil_publico
            puts "Soy un metodo público"
        end

        # Método privado de ejemplo
        def metodo_inutil_privado
            puts "Soy un metodo privado"
        end

        # Método protegido de ejemplo
        def metodo_inutil_protegido
            puts "Soy un metodo protegido"
        end

        # Determina la cantidad de personal de un turno específico
        #
        # @param turno [String] Turno a buscar
        # @return [Integer] Cantidad de personal en ese turno
        # @raise [TypeError] si turno no es un String
        def cantidad_personal_turno(turno)
            raise TypeError, "turno debe ser un String" unless String === turno
            contador = 0
            i = 0
            while @personal[i] != nil
                if @personal[i].turno == turno && (Personal === @personal[i])
                    contador += 1
                end
                i += 1
            end
            contador
        end

        # Obtiene el estado de todos los quirófanos del servicio
        #
        # @return [Array<String>] Array con los estados de los quirófanos
        def estado_quirofanos
            estados = []
            i = 0
            while @quirofanos[i] != nil
                if Quirofano === @quirofanos[i]
                    estados << @quirofanos[i].estado
                end
                i += 1
            end
            estados
        end

        # Compara este servicio con otro para ordenamiento
        #
        # @param other [ServicioQuirurgico] Otro servicio a comparar
        # @return [Integer, nil] -1, 0, 1 o nil si no es comparable
        # @see Comparable
        def <=>(other)
            return nil unless other.is_a?(ServicioQuirurgico)
            @precio_uso <=> other.precio_uso
        end

        # Fusiona este servicio con otro servicio quirúrgico
        #
        # @param other [ServicioQuirurgico] Otro servicio a fusionar
        # @return [ServicioQuirurgico] Nuevo servicio fusionado
        # @raise [TypeError] si other no es un ServicioQuirurgico
        def +(other)
            raise TypeError, "Solo se pueden fusionar servicios quirúrgicos" unless ServicioQuirurgico === other
            
            nuevo_id = @id + other.id
            
            nuevo_nombre = "#{@nombre} + #{other.nombre}"
            
            nuevos_quirofanos = []
            i = 0
            while @quirofanos[i] != nil
                nuevos_quirofanos << @quirofanos[i]
                i += 1
            end
            
            j = 0
            while other.quirofanos[j] != nil
                nuevos_quirofanos << other.quirofanos[j]
                j += 1
            end
            
            nuevo_personal = []
            k = 0
            while @personal[k] != nil
                nuevo_personal << @personal[k]
                k += 1
            end
            
            l = 0
            while other.personal[l] != nil
                nuevo_personal << other.personal[l]
                l += 1
            end
            
            nuevo_precio = (@precio_uso + other.precio_uso) / 2.0
            
            ServicioQuirurgico.new(nuevo_id, nuevo_nombre, nuevos_quirofanos, nuevo_personal, nuevo_precio)
        end

        # Calcula la relación entre la cantidad de personal y la cantidad de quirófanos
        #
        # @return [Float] Proporción de personal disponible por quirófano.
        #   Devuelve 0.0 si no hay quirófanos.
        def disponibilidad_personal_quirofano
            total_personal = @personal.count.to_f
            total_quirofanos = @quirofanos.count.to_f
            total_quirofanos.zero? ? Float::INFINITY : total_personal / total_quirofanos
        end

        # Calcula el costo relativo del servicio dividido por el número de quirófanos
        #
        # @return [Float] Costo promedio por quirófano.
        #   Devuelve 0.0 si no hay quirófanos.
        def costo_relativo_por_quirofano
            precio = @precio_uso.to_f
            total_quirofanos = @quirofanos.count.to_f
            total_quirofanos.zero? ? Float::INFINITY : precio / total_quirofanos
        end

        # Calcula el costo relativo del servicio dividido por la cantidad de personal
        #
        # @return [Float] Costo promedio por miembro del personal.
        #   Devuelve 0.0 si no hay personal.
        def costo_relativo_por_personal
            precio = @precio_uso.to_f
            total_personal = @personal.count.to_f
            total_personal.zero? ? Float::INFINITY : precio / total_personal
        end

                    

        protected :metodo_inutil_protegido
        private :metodo_inutil_privado
    end
end
