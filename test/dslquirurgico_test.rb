# frozen_string_literal: true

require 'test_helper'
require 'sanitarios/dslquirurgico'

class DSLQuirurgicoTest < Test::Unit::TestCase
    def test_clase_existe
        assert(defined?(Sanitarios::DSLQuirurgico))
        assert(Sanitarios::DSLQuirurgico.is_a?(Class))
    end

    def test_initialize_acepta_bloque
        bloque_ejecutado = false
        
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            bloque_ejecutado = true
        end
        
        assert(bloque_ejecutado)
        assert_equal(1, dsl.id)
        assert_equal("Test", dsl.nombre_servicio)
    end

    def test_metodos_dsl_existen
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test")
        
        assert_respond_to(dsl, :tipo)
        assert_respond_to(dsl, :precio)
        assert_respond_to(dsl, :equipamiento)
        assert_respond_to(dsl, :quirofano)
        assert_respond_to(dsl, :personal)
    end

    def test_tipo_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            @tipo = "cirugia mayor"
        end
        
        assert_equal("cirugia mayor", dsl.tipo)
    end

    def test_precio_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            @precio = 15000.0
        end
        
        assert_equal(15000.0, dsl.precio)
    end

    def test_equipamiento_metodos_especificos
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            equipamiento do
                sistema_anestesia_general 2
                monitor_multiparametro 3
                anestesia_local 1
            end
        end
        
        assert_equal(3, dsl.get_equipamiento.size)
        assert_equal(["sistema anestesia general", 2], dsl.get_equipamiento[0])
        assert_equal(["monitor multiparametro", 3], dsl.get_equipamiento[1])
        assert_equal(["anestesia local", 1], dsl.get_equipamiento[2])
    end

    def test_personal_formato_correcto
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            personal 2005001, nombre: "Dr. Poo", turno: "mañana", especialidad: "cirujano"
        end
        
        pers = dsl.personal_global.first
        assert_equal(2005001, pers.id)
        assert_equal("Dr. Poo", pers.nombre)
        assert_equal("mañana", pers.turno)
        assert(pers.is_a?(Sanitarios::Cirujano))
        assert_equal("general", pers.especialidad)
    end

    def test_personal_todas_especialidades
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            personal 1, nombre: "C1", turno: "mañana", especialidad: "cirujano"
            personal 2, nombre: "A1", turno: "tarde", especialidad: "anestesista"
            personal 3, nombre: "E1", turno: "mañana", especialidad: "enfermero"
            personal 4, nombre: "O1", turno: "tarde", especialidad: "otro"
        end
        
        assert_equal(4, dsl.personal_global.size)
        assert(dsl.personal_global[0].is_a?(Sanitarios::Cirujano))
        assert(dsl.personal_global[1].is_a?(Sanitarios::Anestesiologo))
        assert(dsl.personal_global[2].is_a?(Sanitarios::Asistente))
        assert(dsl.personal_global[3].is_a?(Sanitarios::Otros))
    end

    def test_personal_turno_invalido
        assert_raises(ArgumentError) do
            Sanitarios::DSLQuirurgico.new(1, "Test") do
                personal 1, nombre: "Juan", turno: "noche", especialidad: "cirujano"
            end
        end
    end

    def test_quirofano_sin_personal
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            quirofano 101, nombre: "Quirófano Principal", estado: "libre", tipo: "ISO 7"
        end
        
        assert_equal(1, dsl.quirofanos.size)
        quir = dsl.quirofanos.first
        
        assert_equal(101, quir.id)
        assert_equal("libre", quir.estado)
        assert(quir.is_a?(Sanitarios::Bioseguridad))
        assert_equal("ISO 7", quir.nivel_iso)
        assert_equal("media", quir.complejidad_cirugia)
        assert_empty(quir.equipo_medico)
    end

    def test_quirofano_con_personal_dentro
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            quirofano 102, nombre: "Q2", estado: "ocupado", tipo: "Clase A" do
                personal 2005001, nombre: "Dr. Poo", turno: "mañana", especialidad: "cirujano"
                personal 2005002, nombre: "Enf. Tan", turno: "tarde", especialidad: "enfermero"
            end
        end
        
        assert_equal(1, dsl.quirofanos.size)
        quir = dsl.quirofanos.first
        
        assert_equal(2, quir.equipo_medico.size)
        assert_equal("Dr. Poo", quir.equipo_medico[0].nombre)
        assert_equal("primer asistente quirurgico", quir.equipo_medico[1].especialidad)
        assert(quir.is_a?(Sanitarios::Funcional))
        assert_equal("invasión mínima", quir.tipo_invasion)
        assert_equal("general", quir.tipo_anestesia)
    end

    def test_varios_quirofanos
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            quirofano 101, nombre: "Q1", estado: "libre", tipo: "ISO 5"
            quirofano 102, nombre: "Q2", estado: "ocupado", tipo: "Clase A" do
                personal 1, nombre: "Juan", turno: "mañana", especialidad: "cirujano"
            end
            quirofano 103, nombre: "Q3", estado: "libre", tipo: "ISO 7"
        end
        
        assert_equal(3, dsl.quirofanos.size)
        assert_equal("libre", dsl.quirofanos[0].estado)
        assert_equal("ocupado", dsl.quirofanos[1].estado)
        assert_equal(1, dsl.quirofanos[1].equipo_medico.size)
        assert_empty(dsl.quirofanos[2].equipo_medico)
    end

    def test_validacion_equipamiento_mayor_con_elementos_menores
        assert_raises(RuntimeError) do
            dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
                @tipo = "cirugia mayor"
                @precio = 1000.0
                equipamiento do
                    sistema_anestesia_general 2
                    anestesia_local 1
                end
            end
            dsl.construir_servicio
        end
    end

    def test_equipamiento_mayor_valido
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            @tipo = "cirugia mayor"
            @precio = 1000.0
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

    def test_to_s_con_quirofano_y_personal_dentro
        dsl = Sanitarios::DSLQuirurgico.new(1, "Test") do
            @tipo = "cirugia mayor"
            @precio = 150.0
            equipamiento do
                sistema_anestesia_general 2
            end
            quirofano 101, nombre: "Principal", estado: "ocupado", tipo: "Clase A" do
                personal 1, nombre: "Dr. Interno", turno: "mañana", especialidad: "cirujano"
                personal 2, nombre: "Enf. Interna", turno: "tarde", especialidad: "enfermero"
            end
            personal 3, nombre: "Dr. Externo", turno: "mañana", especialidad: "cirujano"
        end
        
        resultado = dsl.to_s
        
        assert(resultado.include?("Servicio Quirúrgico: Test"))
        assert(resultado.include?("Tipo: cirugia mayor"))
        assert(resultado.include?("Precio: 150.00 €/h"))
        assert(resultado.include?("sistema anestesia general : 2"))
        assert(resultado.include?("Quirófano 101, nombre: Principal, estado: ocupado"))
        assert(resultado.include?("Dr. Interno"))
        assert(resultado.include?("Dr. Externo"))
    end

    def test_construir_servicio_completo
        dsl = Sanitarios::DSLQuirurgico.new(1, "Hospital Central") do
            @tipo = "cirugia menor"
            @precio = 75.50
            equipamiento do
                anestesia_local 3
                monitor_simple 5
            end
            quirofano 201, nombre: "Quirófano 1", estado: "libre", tipo: "ISO 5"
            quirofano 202, nombre: "Quirófano 2", estado: "ocupado", tipo: "Clase B" do
                personal 1001, nombre: "Dr. García", turno: "mañana", especialidad: "cirujano"
                personal 1002, nombre: "Enf. López", turno: "tarde", especialidad: "enfermero"
            end
            personal 1003, nombre: "Dra. Martínez", turno: "tarde", especialidad: "anestesista"
        end
        
        servicio = dsl.construir_servicio
        assert(servicio.is_a?(Sanitarios::CirugiaMenor))
        assert_equal("Hospital Central", servicio.nombre)
        assert_equal(75.50, servicio.precio_uso)
        assert_equal(2, servicio.quirofanos.size)
        assert_equal(3, servicio.personal.size)
    end
end