require_relative "utiles"

module Sanitarios
    class ServicioQuirurgico
        attr_reader :id, :nombre, :quirofanos, :personal

        @@total_quirofanos = 0
        @@total_personal = 0

        def initialize(id, nombre, quirofanos = [], personal = [])
            raise TypeError, "id debe ser un entero" unless Integer === id
            raise TypeError, "nombre debe ser un String" unless String === nombre
            raise TypeError, "quirofanos debe ser un Array" unless Array === quirofanos
            raise TypeError, "personal debe ser un Array" unless Array === personal
            raise ArgumentError, "Servicio inválido" unless Sanitarios::Utiles.pertenece(nombre, Sanitarios::Constantes::SERVICIOS)
            @id = id
            @nombre = nombre
            @quirofanos = quirofanos
            @personal = personal

            @@total_quirofanos += Sanitarios::Utiles.contar(@quirofanos)
            @@total_personal += Sanitarios::Utiles.contar(@personal)
        end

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
            resultado
        end

        def numero_quirofanos
            Sanitarios::Utiles.contar(@quirofanos)
        end

        def cantidad_personal
            Sanitarios::Utiles.contar(@personal)
        end

        def self.total_quirofanos
            @@total_quirofanos
        end

        def self.total_personal
            @@total_personal
        end

        def self.reset_totales
            @@total_quirofanos = 0
            @@total_personal = 0
        end
        def ==(other)
            @id == other.id && @nombre == other.nombre && @quirofanos == other.quirofanos && @personal = other.personal
        end

        def metodo_inutil_publico
            puts "Soy un metodo público"
        end

        def metodo_inutil_privado
            puts "Soy un metodo privado"
        end

        def metodo_inutil_protegido
            puts "Soy un metodo protegido"
        end

        protected :metodo_inutil_protegido
        private :metodo_inutil_privado
    end
end
