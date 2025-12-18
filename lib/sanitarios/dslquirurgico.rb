# frozen_string_literal: true

require_relative 'servicio_quirurgico'
require_relative 'cirugia_mayor'
require_relative 'cirugia_menor'

module Sanitarios
    class DSLQuirurgico
        attr_reader :id, :nombre_servicio, :equipamiento, :quirofanos, :personal_global
        attr_accessor :tipo, :precio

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

		def get_equipamiento
			@equipamiento
		end

        def equipamiento(&block)
            instance_eval(&block)
        end

        def sistema_anestesia_general(cantidad)
            @equipamiento << ["sistema anestesia general", cantidad]
        end

        def monitor_multiparametro(cantidad)
            @equipamiento << ["monitor multiparametro", cantidad]
        end

        def equipo_reanimacion(cantidad)
            @equipamiento << ["equipo reanimacion", cantidad]
        end

        def ventilador_mecanico(cantidad)
            @equipamiento << ["ventilador mecanico", cantidad]
        end

        def anestesia_local(cantidad)
            @equipamiento << ["anestesia local", cantidad]
        end

        def monitor_simple(cantidad)
            @equipamiento << ["monitor simple", cantidad]
        end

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