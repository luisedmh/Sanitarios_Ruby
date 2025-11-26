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
    end
end