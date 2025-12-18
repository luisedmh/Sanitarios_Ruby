require_relative 'servicio_quirurgico'
require_relative 'cirugia_mayor'
require_relative 'cirugia_menor'

module Sanitarios

    class DSLQuirurgico
        def initialize(&block)
            @id = nil
            @tipo = nil
            @nombre_servicio = nil  
            @precio = nil
            @equipamiento = {}
            @quirofanos = []
            @personal_global = []
            @en_modo_equipamiento = false
            @id = nil  # <-- Nuevo: ID desde bloque
            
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

        def id(valor)
            @id = valor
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

        def equipamiento(&block)
            @en_modo_equipamiento = true
            instance_eval(&block)
            @en_modo_equipamiento = false
            end

        def method_missing(nombre_metodo, *args, &block)
            if @en_modo_equipamiento && args.size == 1
                # Convertir :sistema_anestesia_general a "sistema anestesia general"
                nombre_elemento = nombre_metodo.to_s.gsub('_', ' ')
                @equipamiento[nombre_elemento] = args.first
            else
                super
            end
        end

        def equipamiento(&block)
            @equipamiento = {}
            instance_eval(&block)
        end
        
        # MÉTODOS ESPECÍFICOS para cada elemento (más claro que method_missing)
        
        # Elementos para CIRUGÍA MAYOR
        def sistema_anestesia_general(cantidad)
            @equipamiento["sistema anestesia general"] = cantidad
        end
        
        def monitor_multiparametro(cantidad)
            @equipamiento["monitor multiparametro"] = cantidad
        end
        
        def equipo_reanimacion(cantidad)
            @equipamiento["equipo reanimacion"] = cantidad
        end
        
        def ventilador_mecanico(cantidad)
            @equipamiento["ventilador mecanico"] = cantidad
        end
        
        # Elementos para CIRUGÍA MENOR  
        def anestesia_local(cantidad)
            @equipamiento["anestesia local"] = cantidad
        end
        
        def monitor_simple(cantidad)
            @equipamiento["monitor simple"] = cantidad
        end
        
        # También podemos tener un método genérico por si acaso
        def agregar_equipo(nombre, cantidad)
            @equipamiento[nombre] = cantidad
        end

        def equip
            @equipamiento
        end
    end

end