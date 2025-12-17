require_relative 'servicio_quirurgico'
require_relative 'cirugia_mayor'
require_relative 'cirugia_menor'

module Sanitarios

    class DSLQuirurgico
        def initialize(id, &block)
            @id = id
            
            @tipo = nil
            @nombre_servicio = nil
            @precio = nil
            @equipamiento = {}
            @quirofanos = []
            @personal_global = []
            
            instance_eval(&block) if block_given?
        end

        def estado_interno
            {
                id: @id,
                tipo: @tipo,
                nombre: @nombre_servicio,
                precio: @precio,
                equipamiento: @equipamiento,
                quirofanos: @quirofanos,
                personal_global: @personal_global
            }
        end

        def tipo(valor)
            @tipo = valor
        end

        def nombre(valor)
            @nombre_servicio = valor
        end

        def precio(valor)
            @precio = valor
        end
    end

end