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
            # Validar turno
            unless ["mañana", "tarde"].include?(turno)
                raise ArgumentError, "Turno inválido: #{turno}. Debe ser 'mañana' o 'tarde'"
            end
            
            # Validar especialidad
            especialidades_validas = ["cirujano", "anestesista", "enfermero", "otro"]
            unless especialidades_validas.include?(especialidad)
                raise ArgumentError, "Especialidad inválida: #{especialidad}"
            end
            
            # Crear estructura del personal
            pers = {
                id: numero,
                nombre: nombre,
                turno: turno,
                especialidad: especialidad
            }
            
            # ¿Estamos dentro de un quirófano?
            if @quirofano_actual
            # Agregar al quirófano actual
                @quirofano_actual[:personal] << pers
            else
            # Agregar a la lista global
                @personal_global << pers
            end
        end
        
        # Getter para tests
        attr_reader :personal_global


        def quirofano(numero, nombre:, estado:, tipo:, &block)
            # Validar estado
            unless ["libre", "ocupado"].include?(estado)
                raise ArgumentError, "Estado inválido: #{estado}. Debe ser 'libre' o 'ocupado'"
            end
            
            # Validar tipo
            tipos_validos = ["Clase A", "Clase B", "Clase C", "ISO 5", "ISO 6", "ISO 7"]
            unless tipos_validos.include?(tipo)
                raise ArgumentError, "Tipo de quirófano inválido: #{tipo}"
            end
            
            # Crear estructura del quirófano
            quir = {
                id: numero,
                nombre: nombre,
                estado: estado,
                tipo: tipo,
                personal: []
            }
            
            # Guardar en lista temporal antes de evaluar bloque
            @quirofanos << quir
            
            # Evaluar bloque interno si existe (para personal dentro del quirófano)
            if block_given?
            # Guardar el quirófano actual en contexto
            quirofano_anterior = @quirofano_actual
            @quirofano_actual = quir
            
            # Evaluar el bloque
            instance_eval(&block)
            
            # Restaurar contexto
            @quirofano_actual = quirofano_anterior
            end
        end

        attr_reader :quirofanos
    
        




        def construir_servicio
            validar_configuracion_minima
            validar_equipamiento_segun_tipo
            
            # Convertir estructuras a objetos reales
            objetos_quirofanos = construir_quirofanos
            objetos_personal = construir_personal_completo
            
            case @tipo
            when "cirugia mayor"
                construir_cirugia_mayor(objetos_quirofanos, objetos_personal)
            when "cirugia menor"
                construir_cirugia_menor(objetos_quirofanos, objetos_personal)
            else
                raise "Tipo de servicio no especificado o inválido: #{@tipo}"
            end
        end




        def to_s
            # Primero construimos el servicio para validar
            servicio = construir_servicio
            
            output = ""
            output << "Servicio Quirúrgico: #{@nombre_servicio}\n"
            output << "=" * 50 + "\n"
            output << "Tipo: #{@tipo}\n"
            output << "Precio: #{'%.2f' % @precio} €/h\n"
            output << "Equipamiento:\n"
            
            # Equipamiento simple
            if @equipamiento.empty?
                output << "  (sin equipamiento)\n"
            else
                @equipamiento.each do |nombre, cantidad|
                    output << "  - #{nombre} : #{cantidad}\n"
                end
            end
            
            # Quirófanos simple
            output << "Salas:\n"
            if @quirofanos.empty?
                output << "  (sin quirófanos)\n"
            else
                @quirofanos.each do |quir|
                    output << "  - Quirófano #{quir[:id]}, nombre: #{quir[:nombre]}, "
                    output << "estado: #{quir[:estado]}, tipo: #{quir[:tipo]}\n"
                end
            end
            
            # Personal simple (todos juntos)
            output << "Personal:\n"
            
            # Combinar todo el personal
            todo_personal = @personal_global.dup
            @quirofanos.each do |quir|
                todo_personal.concat(quir[:personal])
            end
            
            if todo_personal.empty?
                output << "  (sin personal)\n"
            else
                todo_personal.each do |pers|
                    output << "  - #{pers[:especialidad]} #{pers[:id]}, "
                    output << "nombre: #{pers[:nombre]}, "
                    output << "turno: #{pers[:turno]}, "
                    output << "especialidad: #{pers[:especialidad]}\n"
                end
            end
            
            output
        end
        
        private
        
        # VALIDACIONES
        
        def validar_configuracion_minima
            raise "ID no especificado. Use 'id NUMERO'" if @id.nil?
            raise "Nombre no especificado. Use 'nombre \"NOMBRE\"'" if @nombre_servicio.nil?
            raise "Tipo no especificado. Use 'tipo \"cirugia mayor\"' o 'tipo \"cirugia menor\"'" if @tipo.nil?
            raise "Precio no especificado. Use 'precio NUMERO'" if @precio.nil?
        end
        
        def validar_equipamiento_segun_tipo
            case @tipo
            when "cirugia mayor"
                validar_equipamiento_mayor
            when "cirugia menor"
                validar_equipamiento_menor
            end
        end
        
        def validar_equipamiento_mayor
            # Para cirugía mayor, solo permitimos elementos mayores
            elementos_mayores = [
                "sistema anestesia general",
                "monitor multiparametro", 
                "equipo reanimacion",
                "ventilador mecanico"
            ]
            
            elementos_menores = [
                "anestesia local",
                "monitor simple"
            ]
            
            # Verificar que no hay elementos menores en equipamiento mayor
            elementos_menores.each do |elemento|
                if @equipamiento.key?(elemento) && @equipamiento[elemento] > 0
                    raise "Elemento '#{elemento}' no válido para cirugía mayor. " \
                        "Use solo: #{elementos_mayores.join(', ')}"
                end
            end
        end
        
        def validar_equipamiento_menor
            # Para cirugía menor, solo permitimos elementos menores
            elementos_mayores = [
                "sistema anestesia general",
                "monitor multiparametro",
                "equipo reanimacion",
                "ventilador mecanico"
            ]
            
            elementos_menores = [
                "anestesia local",
                "monitor simple"
            ]
            
            # Verificar que no hay elementos mayores en equipamiento menor
            elementos_mayores.each do |elemento|
                if @equipamiento.key?(elemento) && @equipamiento[elemento] > 0
                    raise "Elemento '#{elemento}' no válido para cirugía menor. " \
                        "Use solo: #{elementos_menores.join(', ')}"
                end
            end
        end
        
        # CONSTRUCCIÓN DE OBJETOS
        
        def construir_quirofanos
            @quirofanos.map do |quir_hash|
                construir_quirofano_individual(quir_hash)
            end
        end
        
        def construir_quirofano_individual(quir_hash)
            # Determinar si es Funcional o Bioseguridad
            tipo_quir = quir_hash[:tipo]
            
            case tipo_quir
            when "Clase A", "Clase B", "Clase C"
                # Quirófano Funcional
                Sanitarios::Funcional.new(
                    quir_hash[:id],
                    quir_hash[:estado],
                    ["Equipo básico", "Mesa quirúrgica", "Iluminación"],  # equipo médico
                    determinar_tipo_invasion(tipo_quir),  # tipo_invasion según clase
                    "general"  # tipo_anestesia (valor por defecto)
                )
            when "ISO 5", "ISO 6", "ISO 7"
                # Quirófano Bioseguridad
                Sanitarios::Bioseguridad.new(
                    quir_hash[:id],
                    quir_hash[:estado],
                    ["Equipo estéril", "Filtros HEPA", "Presión positiva"],  # equipo médico
                    tipo_quir,  # nivel_iso
                    determinar_complejidad(tipo_quir)  # complejidad_cirugia según ISO
                )
            else
                raise "Tipo de quirófano no reconocido: #{tipo_quir}. " \
                        "Válidos: Clase A, Clase B, Clase C, ISO 5, ISO 6, ISO 7"
            end
        end
        
        def determinar_tipo_invasion(clase)
            case clase
            when "Clase A" then "invasión mínima"
            when "Clase B" then "invasión media"
            when "Clase C" then "invasión alta"
            else "invasión media"
            end
        end
        
        def determinar_complejidad(iso)
            case iso
            when "ISO 5" then "ultra alta"
            when "ISO 6" then "alta"
            when "ISO 7" then "media"
            else "media"
            end
        end
        
        def construir_personal_completo
            # Personal global + personal de todos los quirófanos
            personal_total = @personal_global.dup
            
            @quirofanos.each do |quir_hash|
                personal_total.concat(quir_hash[:personal])
            end
            
            personal_total.map do |pers_hash|
                construir_personal_individual(pers_hash)
            end
        end
        
        def construir_personal_individual(pers_hash)
            case pers_hash[:especialidad]
            when "cirujano"
                Sanitarios::Cirujano.new(
                    pers_hash[:id],
                    pers_hash[:nombre],
                    pers_hash[:turno],
                    "general"  # Especialidad fija
                )
            when "anestesista"
                Sanitarios::Anestesiologo.new(
                    pers_hash[:id],
                    pers_hash[:nombre],
                    pers_hash[:turno],
                    "administracion"  # Especialidad fija (debe ser válida para Anestesiologo)
                )
            when "enfermero"
                Sanitarios::Asistente.new(
                    pers_hash[:id],
                    pers_hash[:nombre],
                    pers_hash[:turno],
                    "primer asistente quirurgico"  # Especialidad fija (debe ser válida para Asistente)
                )
            when "otro"
                Sanitarios::Otros.new(
                    pers_hash[:id],
                    pers_hash[:nombre],
                    pers_hash[:turno],
                    "residente"  # Especialidad fija (debe ser válida para Otros)
                )
            else
                raise "Especialidad no reconocida: #{pers_hash[:especialidad]}. " \
                        "Válidas: cirujano, anestesista, enfermero, otro"
            end
        end
        
        # CONSTRUCCIÓN FINAL DEL SERVICIO
        
        def construir_cirugia_mayor(quirofanos, personal)
            Sanitarios::CirugiaMayor.new(
                @id,
                @nombre_servicio,
                quirofanos,
                personal,
                @precio,
                @equipamiento["sistema anestesia general"] || 0,
                @equipamiento["monitor multiparametro"] || 0,
                @equipamiento["equipo reanimacion"] || 0,
                @equipamiento["ventilador mecanico"] || 0
            )
        end
        
        def construir_cirugia_menor(quirofanos, personal)
            Sanitarios::CirugiaMenor.new(
                @id,
                @nombre_servicio,
                quirofanos,
                personal,
                @precio,
                @equipamiento["anestesia local"] || 0,
                @equipamiento["monitor simple"] || 0
            )
        end
    end
end