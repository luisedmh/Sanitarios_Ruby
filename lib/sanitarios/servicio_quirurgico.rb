require_relative "utiles"

module Sanitarios
    class ServicioQuirurgico
        attr_reader :id, :nombre, :quirofanos, :personal

        @@total_quirofanos = 0
        @@total_personal = 0

        def initialize(id, nombre, quirofanos = [], personal = [])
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
            for q in @quirofanos
                resultado += "- #{q}\n"
            end
            resultado += "Personal:\n"
            for p in @personal
                resultado += "- #{p}\n"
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
    end
end
