module Sanitarios
    # Clase que representa un servicio de cirugía mayor
    # Hereda de ServicioQuirurgico
    #
    # @attr_reader [Integer] numero_sistemas_avanzados_anestesia_general Número de sistemas de anestesia general
    # @attr_reader [Integer] numero_monitores_multiparametro Número de monitores multiparámetro
    # @attr_reader [Integer] numero_equipos_reanimacion Número de equipos de reanimación
    # @attr_reader [Integer] numero_ventiladores_mecanicos Número de ventiladores mecánicos
    class CirugiaMayor < ServicioQuirurgico

        attr_reader :numero_sistemas_avanzados_anestesia_general, :numero_monitores_multiparametro, :numero_equipos_reanimacion, :numero_ventiladores_mecanicos

        # Inicializa un servicio de cirugía mayor
        #
        # @param id [Integer] Identificador
        # @param nombre [String] Nombre del servicio
        # @param quirofanos [Array<Quirofano>] Quirófanos del servicio
        # @param personal [Array<Personal>] Personal del servicio
        # @param precio_uso [Float] Precio de uso del servicio
        # @param numero_sistemas_avanzados_anestesia_general [Integer] Número de sistemas de anestesia general
        # @param numero_monitores_multiparametro [Integer] Número de monitores multiparámetro
        # @param numero_equipos_reanimacion [Integer] Número de equipos de reanimación
        # @param numero_ventiladores_mecanicos [Integer] Número de ventiladores mecánicos
        # @raise [TypeError] si algún parámetro no es del tipo esperado
        def initialize(id, nombre, quirofanos = [], personal = [], precio_uso, numero_sistemas_avanzados_anestesia_general, numero_monitores_multiparametro, numero_equipos_reanimacion, numero_ventiladores_mecanicos)
            raise TypeError, "numero de sistemas avanzados debe ser un Entero" unless Integer === numero_sistemas_avanzados_anestesia_general
            raise TypeError, "numero de monitores multiparametro debe ser un Entero" unless Integer === numero_monitores_multiparametro
            raise TypeError, "numero de equipos de reanimacion debe ser un Entero" unless Integer === numero_equipos_reanimacion
            raise TypeError, "numero de ventiladores mecanicos debe ser un Entero" unless Integer === numero_ventiladores_mecanicos

            
            super(id, nombre, quirofanos, personal, precio_uso)
            @numero_sistemas_avanzados_anestesia_general = numero_sistemas_avanzados_anestesia_general
            @numero_monitores_multiparametro = numero_monitores_multiparametro
            @numero_equipos_reanimacion = numero_equipos_reanimacion
            @numero_ventiladores_mecanicos = numero_ventiladores_mecanicos
        end

        # Devuelve la representación en cadena del servicio de cirugía mayor
        #
        # @return [String] Información completa del servicio
        def to_s
            resultado = super
            resultado += "Numero de sistemas avanzados de anestesia general: #{@numero_sistemas_avanzados_anestesia_general}\n"
            resultado += "Numero de monitores multiparametro: #{@numero_monitores_multiparametro}\n"
            resultado += "Numero de equipos de reanimacion: #{@numero_equipos_reanimacion}\n"
            resultado += "Numero de ventiladores mecanicos: #{@numero_ventiladores_mecanicos}\n"
            resultado
        end

        # Fusiona dos servicios de cirugía mayor
        #
        # @param other [CirugiaMayor] Otro servicio de cirugía mayor a fusionar
        # @return [CirugiaMayor] Nuevo servicio fusionado
        # @raise [TypeError] si other no es un CirugiaMayor
        def +(other)
            return super unless CirugiaMayor === other
            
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

            nuevo_numero_sistemas = @numero_sistemas_avanzados_anestesia_general + other.numero_sistemas_avanzados_anestesia_general
            nuevo_numero_monitores = @numero_monitores_multiparametro + other.numero_monitores_multiparametro
            nuevo_numero_equipos = @numero_equipos_reanimacion + other.numero_equipos_reanimacion
            nuevo_numero_ventiladors = @numero_ventiladores_mecanicos + other.numero_ventiladores_mecanicos

            CirugiaMayor.new(nuevo_id, nuevo_nombre, nuevos_quirofanos, nuevo_personal, nuevo_precio, nuevo_numero_sistemas, nuevo_numero_monitores, nuevo_numero_equipos, nuevo_numero_ventiladors)
        end
    end
end