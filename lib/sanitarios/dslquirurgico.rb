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

        def personal(numero, nombre:, turno:, especialidad:)
            unless ["mañana", "tarde"].include?(turno)
                raise ArgumentError, "Turno inválido: #{turno}. Debe ser 'mañana' o 'tarde'"
            end
            
            especialidades_validas = ["cirujano", "anestesista", "enfermero", "otro"]
            unless especialidades_validas.include?(especialidad)
                raise ArgumentError, "Especialidad inválida: #{especialidad}"
            end
            
            pers = {
                id: numero,
                nombre: nombre,
                turno: turno,
                especialidad: especialidad
            }
            
            @personal_global << pers
        end
        
        # Getter para tests
        attr_reader :personal_global
    end

end