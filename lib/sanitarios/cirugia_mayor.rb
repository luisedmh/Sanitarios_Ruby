module Sanitarios
    class CirugiaMayor < ServicioQuirurgico

        attr_reader :numero_sistemas_avanzados_anestesia_general, :numero_monitores_multiparametro, :numero_equipos_reanimacion, :numero_ventiladores_mecanicos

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

        def to_s
            resultado = super
            resultado += "Numero de sistemas avanzados de anestesia general: #{@numero_sistemas_avanzados_anestesia_general}\n"
            resultado += "Numero de monitores multiparametro: #{@numero_monitores_multiparametro}\n"
            resultado += "Numero de equipos de reanimacion: #{@numero_equipos_reanimacion}\n"
            resultado += "Numero de ventiladores mecanicos: #{@numero_ventiladores_mecanicos}\n"
            resultado
        end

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