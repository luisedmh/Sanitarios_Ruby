# frozen_string_literal: true

require_relative 'servicio_quirurgico'
require_relative 'cirugia_mayor'
require_relative 'cirugia_menor'

module Sanitarios
    # Clase que actúa como un DSL para la configuración de servicios quirúrgicos.
    # Permite definir el equipamiento, los quirófanos y el personal asociado de forma declarativa.
    #
    # @author Tu Nombre o Organización
    class DSLQuirurgico
        # @return [Integer] Identificador único del servicio.
        attr_reader :id
        # @return [String] Nombre descriptivo del servicio médico.
        attr_reader :nombre_servicio
        # @return [Array<Array(String, Integer)>] Lista de equipamiento almacenado como pares [nombre, cantidad].
        attr_reader :equipamiento
        # @return [Array<Object>] Lista de objetos de tipo quirófano (Bioseguridad o Funcional).
        attr_reader :quirofanos
        # @return [Array<Object>] Personal médico asignado globalmente al servicio.
        attr_reader :personal_global
        # @return [String, nil] El tipo de cirugía ('cirugia mayor' o 'cirugia menor').
        attr_accessor :tipo
        # @return [Numeric, nil] Precio por hora del servicio.
        attr_accessor :precio

        # Inicializa una nueva instancia del DSL y ejecuta el bloque de configuración si se proporciona.
        #
        # @param id [Integer] Identificador del servicio.
        # @param nombre_servicio [String] Nombre del servicio.
        # @yield [DSL] Bloque de configuración para definir el servicio.
        def initialize(id, nombre_servicio, &block)
            @id = id
            @nombre_servicio = nombre_servicio
            @tipo = nil
            @precio = nil
            @equipamiento = []
            @quirofanos = []
            @personal_global = []
            @quirofano_actual = nil

            instance_eval(&block) if block_given?
        end

        # Obtiene la lista actual de equipamiento.
        # @return [Array<Array(String, Integer)>]
        def get_equipamiento
            @equipamiento
        end

        # Permite agrupar definiciones de equipamiento dentro de un bloque.
        # @yield Bloque con llamadas a métodos de equipamiento (ej. sistema_anestesia_general).
        def equipamiento(&block)
            instance_eval(&block)
        end

        # Añade un sistema de anestesia general al inventario.
        # @param cantidad [Integer] Número de unidades.
        def sistema_anestesia_general(cantidad)
            @equipamiento << ["sistema anestesia general", cantidad]
        end

        # Añade monitores multiparámetro al inventario.
        # @param cantidad [Integer] Número de unidades.
        def monitor_multiparametro(cantidad)
            @equipamiento << ["monitor multiparametro", cantidad]
        end

        # Añade equipos de reanimación al inventario.
        # @param cantidad [Integer] Número de unidades.
        def equipo_reanimacion(cantidad)
            @equipamiento << ["equipo reanimacion", cantidad]
        end

        # Añade ventiladores mecánicos al inventario.
        # @param cantidad [Integer] Número de unidades.
        def ventilador_mecanico(cantidad)
            @equipamiento << ["ventilador mecanico", cantidad]
        end

        # Añade anestesia local al inventario.
        # @param cantidad [Integer] Número de unidades.
        def anestesia_local(cantidad)
            @equipamiento << ["anestesia local", cantidad]
        end

        # Añade monitores simples al inventario.
        # @param cantidad [Integer] Número de unidades.
        def monitor_simple(cantidad)
            @equipamiento << ["monitor simple", cantidad]
        end

        # Define un quirófano y lo añade al servicio.
        #
        # @param numero [Integer] Número identificador de la sala.
        # @param nombre [String] Nombre descriptivo de la sala.
        # @param estado [String] Estado actual ('libre' o 'ocupado').
        # @param tipo [String] Categoría (Clase A/B/C o ISO 5/6/7).
        # @yield Bloque opcional para asignar personal específico a este quirófano.
        # @raise [ArgumentError] Si el estado o el tipo no son válidos.
        def quirofano(numero, nombre:, estado:, tipo:, &block)
            unless %w[libre ocupado].include?(estado)
                raise ArgumentError, "Estado inválido: #{estado}"
            end

            tipos_validos = ["Clase A", "Clase B", "Clase C", "ISO 5", "ISO 6", "ISO 7"]
            unless tipos_validos.include?(tipo)
                raise ArgumentError, "Tipo de quirófano inválido: #{tipo}"
            end

            if tipo.include?("ISO")
                complejidad = case tipo
                              when "ISO 5" then "ultra alta"
                              when "ISO 6" then "alta"
                              when "ISO 7" then "media"
                              else "media"
                              end
                quir = Bioseguridad.new(numero, estado, [], tipo, complejidad)
            elsif tipo.include?("Clase")
                tipo_invasion = case tipo
                                when "Clase A" then "invasión mínima"
                                when "Clase B" then "invasión media"
                                when "Clase C" then "invasión alta"
                                else "invasión media"
                                end
                quir = Funcional.new(numero, estado, [], tipo_invasion, "general")
            end

            quir.instance_variable_set(:@nombre, nombre)
            quir.instance_variable_set(:@tipo, tipo)

            @quirofano_actual = quir
            instance_eval(&block) if block_given?
            @quirofanos << quir
            @quirofano_actual = nil
        end

        # Añade un miembro del personal al servicio o a un quirófano específico si está dentro de su bloque.
        #
        # @param numero [Integer] Identificador del trabajador.
        # @param nombre [String] Nombre completo.
        # @param turno [String] Turno asignado ('mañana' o 'tarde').
        # @param especialidad [String] Cargo ('cirujano', 'anestesista', 'enfermero', 'otro').
        # @raise [ArgumentError] Si el turno o la especialidad no son válidos.
        def personal(numero, nombre:, turno:, especialidad:)
            unless ["mañana", "tarde"].include?(turno)
                raise ArgumentError, "Turno inválido: #{turno}"
            end

            unless ["cirujano", "anestesista", "enfermero", "otro"].include?(especialidad)
                raise ArgumentError, "Especialidad inválida: #{especialidad}"
            end

            pers = case especialidad
                   when "cirujano"
                       Cirujano.new(numero, nombre, turno, "general")
                   when "anestesista"
                       Anestesiologo.new(numero, nombre, turno, "administracion")
                   when "enfermero"
                       Asistente.new(numero, nombre, turno, "primer asistente quirurgico")
                   when "otro"
                       Otros.new(numero, nombre, turno, "residente")
                   end

            if @quirofano_actual
                @quirofano_actual.equipo_medico << pers
            else
                @personal_global << pers
            end
        end

        # Valida los datos y construye el objeto final de cirugía (Mayor o Menor).
        #
        # @return [Sanitarios::CirugiaMayor, Sanitarios::CirugiaMenor] El objeto de servicio construido.
        # @raise [StandardError] Si faltan datos obligatorios o el equipamiento no coincide con el tipo de cirugía.
        def construir_servicio
            raise "Tipo no especificado" if @tipo.nil?
            raise "Precio no especificado" if @precio.nil?

            validar_equipamiento

            todo_personal = @personal_global.dup
            @quirofanos.each do |quir|
                todo_personal.concat(quir.equipo_medico)
            end

            equip_hash = Hash[@equipamiento]

            case @tipo
            when "cirugia mayor"
                Sanitarios::CirugiaMayor.new(
                    @id,
                    @nombre_servicio,
                    @quirofanos,
                    todo_personal,
                    @precio,
                    equip_hash["sistema anestesia general"] || 0,
                    equip_hash["monitor multiparametro"] || 0,
                    equip_hash["equipo reanimacion"] || 0,
                    equip_hash["ventilador mecanico"] || 0
                )
            when "cirugia menor"
                Sanitarios::CirugiaMenor.new(
                    @id,
                    @nombre_servicio,
                    @quirofanos,
                    todo_personal,
                    @precio,
                    equip_hash["anestesia local"] || 0,
                    equip_hash["monitor simple"] || 0
                )
            else
                raise "Tipo de servicio no válido: #{@tipo}"
            end
        end

        # Genera una representación textual detallada de la configuración del servicio.
        # @return [String]
        def to_s
            output = []
            output << "Servicio Quirúrgico: #{@nombre_servicio}"
            output << "=" * 50
            output << "Tipo: #{@tipo || 'No especificado'}"
            output << "Precio: #{@precio ? ('%.2f' % @precio) + ' €/h' : 'No especificado'}"
            output << "Equipamiento:"
            
            if @equipamiento.empty?
                output << "  (sin equipamiento)"
            else
                @equipamiento.each do |nombre, cantidad|
                    output << "  - #{nombre} : #{cantidad}"
                end
            end
            
            output << "Salas:"
            if @quirofanos.empty?
                output << "  (sin quirófanos)"
            else
                @quirofanos.each do |quir|
                    nombre_quir = quir.instance_variable_get(:@nombre) rescue "Sin nombre"
                    tipo_quir = quir.instance_variable_get(:@tipo) || 
                                quir.nivel_iso || 
                                quir.tipo_invasion || 
                                "No especificado"
                    
                    linea = "  - Quirófano #{quir.id}, nombre: #{nombre_quir}, "
                    linea << "estado: #{quir.estado}, tipo: #{tipo_quir}"
                    
                    if !quir.equipo_medico.empty?
                        nombres = quir.equipo_medico.map(&:nombre)
                        linea << ", equipo: (#{nombres.join(', ')})"
                    end
                    
                    output << linea
                end
            end
            
            output << "Personal:"
            todo_personal = @personal_global.dup
            @quirofanos.each { |quir| todo_personal.concat(quir.equipo_medico) }
            
            if todo_personal.empty?
                output << "  (sin personal)"
            else
                todo_personal.each do |pers|
                    tipo_pers = pers.class.name.split('::').last
                    output << "  - #{tipo_pers} #{pers.id}, "
                    output << "nombre: #{pers.nombre}, "
                    output << "turno: #{pers.turno}, "
                    output << "especialidad: #{pers.especialidad}"
                end
            end
            
            output.join("\n")
        end

        private

        # Valida que el equipamiento añadido sea compatible con el tipo de cirugía seleccionado.
        # @raise [StandardError] Si se detectan incompatibilidades técnicas.
        def validar_equipamiento
            equip_hash = Hash[@equipamiento]
            
            case @tipo
            when "cirugia mayor"
                if equip_hash["anestesia local"] || equip_hash["monitor simple"]
                    raise "Equipamiento no válido para cirugía mayor"
                end
            when "cirugia menor"
                if equip_hash["sistema anestesia general"] || 
                   equip_hash["monitor multiparametro"] ||
                   equip_hash["equipo reanimacion"] ||
                   equip_hash["ventilador mecanico"]
                    raise "Equipamiento no válido para cirugía menor"
                end
            end
        end
    end
end