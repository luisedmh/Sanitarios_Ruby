# frozen_string_literal: true

require 'test_helper'
require 'sanitarios/dslquirurgico'

class DSLQuirurgicoTest < Test::Unit::TestCase
    def test_clase_existe
        assert(defined?(Sanitarios::DSLQuirurgico))
        assert(Sanitarios::DSLQuirurgico.is_a?(Class))
    end
    
    def test_herencia_de_object
        dsl = Sanitarios::DSLQuirurgico.new
        assert(dsl.is_a?(Object))
        assert(dsl.is_a?(BasicObject))
        assert_equal(Object, Sanitarios::DSLQuirurgico.superclass)
    end
    
    def test_initialize_acepta_bloque
        bloque_ejecutado = false
        
        dsl = Sanitarios::DSLQuirurgico.new do
        bloque_ejecutado = true
        end
        
        assert(bloque_ejecutado)
    end
    
    def test_initialize_sin_bloque
        dsl = Sanitarios::DSLQuirurgico.new
        refute_nil(dsl)
    end
    
    def test_metodos_dsl_existen
        dsl = Sanitarios::DSLQuirurgico.new
        
        assert_respond_to(dsl, :id)
        assert_respond_to(dsl, :tipo)
        assert_respond_to(dsl, :nombre)
        assert_respond_to(dsl, :precio)
        assert_respond_to(dsl, :equipamiento)
    end
    
    def test_id_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        id 100
        end
        
        estado = dsl.estado_interno
        assert_equal(100, estado[:id])
    end
    
    def test_tipo_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        tipo "cirugia mayor"
        end
        
        estado = dsl.estado_interno
        assert_equal("cirugia mayor", estado[:tipo])
    end
    
    def test_nombre_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        nombre "Unidad Quirúrgica LPP"
        end
        
        estado = dsl.estado_interno
        assert_equal("Unidad Quirúrgica LPP", estado[:nombre])
    end
    
    def test_precio_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        precio 15000.0
        end
        
        estado = dsl.estado_interno
        assert_equal(15000.0, estado[:precio])
    end
    
    def test_estado_interno_devuelve_hash
        dsl = Sanitarios::DSLQuirurgico.new
        estado = dsl.estado_interno
        
        assert(estado.is_a?(Hash))
        assert(estado.key?(:id))
        assert(estado.key?(:tipo))
        assert(estado.key?(:nombre))
        assert(estado.key?(:precio))
    end

    def test_equipamiento_metodos_especificos
        dsl = Sanitarios::DSLQuirurgico.new do
            equipamiento do
                sistema_anestesia_general 2
                monitor_multiparametro 3
                anestesia_local 1
            end
        end
        
        equip = dsl.equip
        assert_equal(2, equip["sistema anestesia general"])
        assert_equal(3, equip["monitor multiparametro"])
        assert_equal(1, equip["anestesia local"])
    end

    def test_equipamiento_solo_mayor
        dsl = Sanitarios::DSLQuirurgico.new do
            tipo "cirugia mayor"
            equipamiento do
                sistema_anestesia_general 2
                monitor_multiparametro 3
                equipo_reanimacion 1
                ventilador_mecanico 2
            end
        end
        
        equip = dsl.equip
        assert_equal(4, equip.size)
        refute(equip.key?("anestesia local"))  # No debería estar
    end

    def test_equipamiento_solo_menor
        dsl = Sanitarios::DSLQuirurgico.new do
            tipo "cirugia menor"
            equipamiento do
                anestesia_local 1
                monitor_simple 3
            end
        end
        
        equip = dsl.equip
        assert_equal(2, equip.size)
        assert_equal(1, equip["anestesia local"])
        assert_equal(3, equip["monitor simple"])
    end

    def test_personal_formato_correcto
        dsl = Sanitarios::DSLQuirurgico.new do
            personal 2005001, nombre: "Dr. Poo", turno: "mañana", especialidad: "cirujano"
        end
        
        pers = dsl.personal_global.first
        assert_equal(2005001, pers[:id])
        assert_equal("Dr. Poo", pers[:nombre])
        assert_equal("mañana", pers[:turno])
        assert_equal("cirujano", pers[:especialidad])
    end

    def test_personal_todas_especialidades
        dsl = Sanitarios::DSLQuirurgico.new do
            personal 1, nombre: "C1", turno: "mañana", especialidad: "cirujano"
            personal 2, nombre: "A1", turno: "tarde", especialidad: "anestesista"
            personal 3, nombre: "E1", turno: "mañana", especialidad: "enfermero"
            personal 4, nombre: "O1", turno: "tarde", especialidad: "otro"
        end
        
        especialidades = dsl.personal_global.map { |p| p[:especialidad] }
        assert_equal(["cirujano", "anestesista", "enfermero", "otro"], especialidades)
    end

    def test_personal_turno_invalido
        assert_raises(ArgumentError) do
            Sanitarios::DSLQuirurgico.new do
            personal 1, nombre: "Juan", turno: "noche", especialidad: "cirujano"
            end
        end
        
        assert_raises(ArgumentError) do
            Sanitarios::DSLQuirurgico.new do
            personal 1, nombre: "Juan", turno: "", especialidad: "cirujano"
            end
        end
        
        assert_raises(ArgumentError) do
            Sanitarios::DSLQuirurgico.new do
            personal 1, nombre: "Juan", turno: "Mañana", especialidad: "cirujano"
            end
        end
    end

    def test_quirofano_sin_personal
        dsl = Sanitarios::DSLQuirurgico.new do
            quirofano 101, nombre: "Quirófano Principal", estado: "libre", tipo: "ISO 7"
        end
        
        assert_equal(1, dsl.quirofanos.size)
        quir = dsl.quirofanos.first
        
        assert_equal(101, quir[:id])
        assert_equal("Quirófano Principal", quir[:nombre])
        assert_equal("libre", quir[:estado])
        assert_equal("ISO 7", quir[:tipo])
        assert_empty(quir[:personal])
    end

    def test_quirofano_con_personal_dentro
        dsl = Sanitarios::DSLQuirurgico.new do
            quirofano 102, nombre: "Q2", estado: "ocupado", tipo: "Clase A" do
                personal 2005001, nombre: "Dr. Poo", turno: "mañana", especialidad: "cirujano"
                personal 2005002, nombre: "Enf. Tan", turno: "tarde", especialidad: "enfermero"
            end
        end
        
        assert_equal(1, dsl.quirofanos.size)
        quir = dsl.quirofanos.first
        
        assert_equal(2, quir[:personal].size)
        assert_equal("Dr. Poo", quir[:personal][0][:nombre])
        assert_equal("enfermero", quir[:personal][1][:especialidad])
    end

    def test_varios_quirofanos
        dsl = Sanitarios::DSLQuirurgico.new do
            quirofano 101, nombre: "Q1", estado: "libre", tipo: "ISO 5"
            quirofano 102, nombre: "Q2", estado: "ocupado", tipo: "Clase A" do
            personal 1, nombre: "Juan", turno: "mañana", especialidad: "cirujano"
            end
            quirofano 103, nombre: "Q3", estado: "libre", tipo: "ISO 7"
        end
        
        assert_equal(3, dsl.quirofanos.size)
        assert_equal("libre", dsl.quirofanos[0][:estado])
        assert_equal("ocupado", dsl.quirofanos[1][:estado])
        assert_equal(1, dsl.quirofanos[1][:personal].size)
        assert_empty(dsl.quirofanos[2][:personal])
    end

    def test_especialidades_fijas_personal
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Test"
            tipo "cirugia mayor"
            precio 1000.0
            
            personal 1, nombre: "C1", turno: "mañana", especialidad: "cirujano"
            personal 2, nombre: "A1", turno: "tarde", especialidad: "anestesista"
            personal 3, nombre: "E1", turno: "mañana", especialidad: "enfermero"
            personal 4, nombre: "O1", turno: "tarde", especialidad: "otro"
        end
        
        servicio = dsl.construir_servicio
        
        # Verificar especialidades fijas
        cirujano = servicio.personal.find { |p| p.is_a?(Sanitarios::Cirujano) }
        anestesiologo = servicio.personal.find { |p| p.is_a?(Sanitarios::Anestesiologo) }
        asistente = servicio.personal.find { |p| p.is_a?(Sanitarios::Asistente) }
        otros = servicio.personal.find { |p| p.is_a?(Sanitarios::Otros) }
        
        assert_equal("general", cirujano.especialidad)
        assert_equal("administracion", anestesiologo.especialidad)
        assert_equal("primer asistente quirurgico", asistente.especialidad)
        assert_equal("residente", otros.especialidad)
    end


    def test_personal_en_quirofanos_con_especialidades_fijas
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Test"
            tipo "cirugia mayor"
            precio 1000.0
            
            quirofano 101, nombre: "Q1", estado: "libre", tipo: "Clase A" do
            personal 1, nombre: "Dr. Quirofano", turno: "mañana", especialidad: "cirujano"
            personal 2, nombre: "Enf. Quirofano", turno: "tarde", especialidad: "enfermero"
            end
        end
        
        servicio = dsl.construir_servicio
        
        # Todos deben tener sus especialidades fijas
        servicio.personal.each do |persona|
            case persona
            when Sanitarios::Cirujano
            assert_equal("general", persona.especialidad)
            when Sanitarios::Asistente
            assert_equal("primer asistente quirurgico", persona.especialidad)
            end
        end
    end

    def test_personal_especialidad_invalida_en_construccion        
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Test"
            tipo "cirugia mayor"
            precio 1000.0
        end
        
        # Simulamos un hash con especialidad inválida (no debería ocurrir)
        dsl.instance_variable_set(:@personal_global, [
            {id: 1, nombre: "Test", turno: "mañana", especialidad: "INVALIDO"}
        ])
        
        assert_raises(RuntimeError) { dsl.construir_servicio }
    end


    def test_validacion_equipamiento_mayor_con_elementos_menores
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Test"
            tipo "cirugia mayor"
            precio 1000.0
            
            equipamiento do
            sistema_anestesia_general 2
            anestesia_local 1
            end
        end
        
        assert_raises(RuntimeError) { dsl.construir_servicio }
    end

    def test_equipamiento_mayor_valido
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Test"
            tipo "cirugia mayor"
            precio 1000.0
            
            equipamiento do
            sistema_anestesia_general 2
            monitor_multiparametro 3
            equipo_reanimacion 1
            ventilador_mecanico 2
            end
        end
        
        servicio = dsl.construir_servicio
        assert(servicio.is_a?(Sanitarios::CirugiaMayor))
    end

    def test_to_s_simple
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Unidad Quirúrgica"
            tipo "cirugia menor"
            precio 15.0
        end
        
        resultado = dsl.to_s
        
        # Verificar elementos básicos
        assert(resultado.include?("Servicio Quirúrgico: Unidad Quirúrgica"))
        assert(resultado.include?("Tipo: cirugia menor"))
        assert(resultado.include?("Precio: 15.00 €/h"))
        assert(resultado.include?("Equipamiento:"))
        assert(resultado.include?("Salas:"))
        assert(resultado.include?("Personal:"))
    end

    def test_to_s_con_datos_simples
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Hospital Test"
            tipo "cirugia mayor"
            precio 100.0
            
            equipamiento do
            sistema_anestesia_general 2
            monitor_multiparametro 3
            end
            
            quirofano 101, nombre: "Q1", estado: "libre", tipo: "ISO 7"
            
            personal 2005001, nombre: "Dr. Garcia", turno: "mañana", especialidad: "cirujano"
            personal 2005002, nombre: "Enf. Lopez", turno: "tarde", especialidad: "enfermero"
        end
    end

    def test_to_s_con_quirofano_y_personal_dentro
        dsl = Sanitarios::DSLQuirurgico.new do
            id 1
            nombre "Test"
            tipo "cirugia mayor"
            precio 150.0
            
            quirofano 101, nombre: "Principal", estado: "ocupado", tipo: "Clase A" do
            personal 1, nombre: "Dr. Interno", turno: "mañana", especialidad: "cirujano"
            personal 2, nombre: "Enf. Interna", turno: "tarde", especialidad: "enfermero"
            end
            
            personal 3, nombre: "Dr. Externo", turno: "mañana", especialidad: "cirujano"
        end
        
        resultado = dsl.to_s
        
        # El personal dentro del quirófano también debe aparecer en la sección Personal
        assert(resultado.include?("cirujano 1, nombre: Dr. Interno, turno: mañana, especialidad: cirujano"))
        assert(resultado.include?("enfermero 2, nombre: Enf. Interna, turno: tarde, especialidad: enfermero"))
        assert(resultado.include?("cirujano 3, nombre: Dr. Externo, turno: mañana, especialidad: cirujano"))
        
        # El quirófano debe aparecer
        assert(resultado.include?("Quirófano 101, nombre: Principal, estado: ocupado, tipo: Clase A"))
    end


end