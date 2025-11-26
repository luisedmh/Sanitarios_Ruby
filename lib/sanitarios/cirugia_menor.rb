module Sanitarios
    class CirugiaMenor < ServicioQuirurgico

        attr_reader :numero_sistemas_anestesia_local, :numero_monitores_simples
        def initialize(id, nombre, quirofanos = [], personal = [], precio_uso, numero_sistemas_anestesia_local, numero_monitores_simples)
            raise TypeError, "numero de sistemas de anestesia local debe ser un Entero" unless Integer === numero_sistemas_anestesia_local
            raise TypeError, "numero de monitores simples debe ser un Entero" unless Integer === numero_monitores_simples
            
            super(id, nombre, quirofanos, personal, precio_uso)
            @numero_sistemas_anestesia_local = numero_sistemas_anestesia_local
            @numero_monitores_simples = numero_monitores_simples
        end

        # def to_s
        #     resultado = super
        #     resultado += "Numero de sistemas anestesia local: #{@numero_sistemas_anestesia_local}\n"
        #     resultado += "Numero de monitores simples: #{@numero_monitores_simples}\n"
        #     resultado
        # end
    end
end