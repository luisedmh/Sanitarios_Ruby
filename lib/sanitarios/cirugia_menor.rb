module Sanitarios
    # Clase que representa un servicio de cirugía menor
    # Hereda de ServicioQuirurgico
    #
    # @attr_reader [Integer] numero_sistemas_anestesia_local Número de sistemas de anestesia local
    # @attr_reader [Integer] numero_monitores_simples Número de monitores simples
    class CirugiaMenor < ServicioQuirurgico

        attr_reader :numero_sistemas_anestesia_local, :numero_monitores_simples
        
        # Inicializa un servicio de cirugía menor
        #
        # @param id [Integer] Identificador
        # @param nombre [String] Nombre del servicio
        # @param quirofanos [Array<Quirofano>] Quirófanos del servicio
        # @param personal [Array<Personal>] Personal del servicio
        # @param precio_uso [Float] Precio de uso del servicio
        # @param numero_sistemas_anestesia_local [Integer] Número de sistemas de anestesia local
        # @param numero_monitores_simples [Integer] Número de monitores simples
        # @raise [TypeError] si algún parámetro no es del tipo esperado
        def initialize(id, nombre, quirofanos = [], personal = [], precio_uso, numero_sistemas_anestesia_local, numero_monitores_simples)
            raise TypeError, "numero de sistemas de anestesia local debe ser un Entero" unless Integer === numero_sistemas_anestesia_local
            raise TypeError, "numero de monitores simples debe ser un Entero" unless Integer === numero_monitores_simples
            
            super(id, nombre, quirofanos, personal, precio_uso)
            @numero_sistemas_anestesia_local = numero_sistemas_anestesia_local
            @numero_monitores_simples = numero_monitores_simples
        end

        # Devuelve la representación en cadena del servicio de cirugía menor
        #
        # @return [String] Información completa del servicio
        def to_s
            resultado = super
            resultado += "Numero de sistemas anestesia local: #{@numero_sistemas_anestesia_local}\n"
            resultado += "Numero de monitores simples: #{@numero_monitores_simples}\n"
            resultado
        end

        # Fusiona dos servicios de cirugía menor
        #
        # @param other [CirugiaMenor] Otro servicio de cirugía menor a fusionar
        # @return [CirugiaMenor] Nuevo servicio fusionado
        # @raise [TypeError] si other no es un CirugiaMenor
        def +(other)
            return super unless CirugiaMenor === other
            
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

            nuevo_numero_sistemas = @numero_sistemas_anestesia_local + other.numero_sistemas_anestesia_local
            nuevo_numero_monitores = @numero_monitores_simples+ other.numero_monitores_simples

            CirugiaMenor.new(nuevo_id, nuevo_nombre, nuevos_quirofanos, nuevo_personal, nuevo_precio, nuevo_numero_sistemas, nuevo_numero_monitores)
        end
    end
end