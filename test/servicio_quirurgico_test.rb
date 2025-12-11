require "test_helper"
require "sanitarios/servicio_quirurgico"
require "sanitarios/utiles"


class ServicioQuirurgicoTest < Test::Unit::TestCase
    def setup
        Sanitarios::ServicioQuirurgico.reset_totales

        @quirofanos1 = ["Q1", "Q2"]
        @personal1   = ["Cirujano", "Anestesiologo"]
        @servicio1   = Sanitarios::ServicioQuirurgico.new(1, "quirurgica", @quirofanos1, @personal1, 154.8)

        @quirofanos2 = ["Q3"]
        @personal2   = ["Asistente"]
        @servicio2   = Sanitarios::ServicioQuirurgico.new(2, "quirurgica", @quirofanos2, @personal2, 700.0)
    end

    def test_inicializacion
        assert(@servicio1.instance_of?(Sanitarios::ServicioQuirurgico))
        assert(@servicio2.instance_of?(Sanitarios::ServicioQuirurgico))
        assert_equal(1, @servicio1.id)
        assert_equal("quirurgica", @servicio1.nombre)
        assert_equal(@quirofanos1, @servicio1.quirofanos)
        assert_equal(@personal1, @servicio1.personal)
        assert_equal(154.8, @servicio1.precio_uso)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@servicio1.is_a?(Sanitarios::ServicioQuirurgico))
        assert(@servicio1.is_a?(Object))
        assert(@servicio1.is_a?(BasicObject))
        assert(@servicio1.is_a?(Comparable))
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@servicio1, :numero_quirofanos)
        assert_respond_to(@servicio1, :cantidad_personal)
        assert_respond_to(@servicio1, :to_s)
        assert_respond_to(@servicio1, :metodo_inutil_publico)
        assert_respond_to(@servicio1, :cantidad_personal_turno)
    end

    def test_acceso_metodos
        assert(@servicio1.respond_to?(:metodo_inutil_publico, false))
        assert(@servicio1.respond_to?(:metodo_inutil_privado, true))
        refute(@servicio1.respond_to?(:metodo_inutil_privado, false))
        assert(@servicio1.respond_to?(:metodo_inutil_protegido, true))
        refute(@servicio1.respond_to?(:metodo_inutil_protegido, false))
    end

    def test_metodos_existentes_clase
        assert_respond_to(Sanitarios::ServicioQuirurgico, :total_quirofanos)
        assert_respond_to(Sanitarios::ServicioQuirurgico, :total_personal)
    end

    def test_getters_basicos
        assert_equal(1, @servicio1.id)
        assert_equal("quirurgica", @servicio1.nombre)
        assert_equal(@quirofanos1, @servicio1.quirofanos)
        assert_equal(@personal1, @servicio1.personal)
        assert_equal(154.8, @servicio1.precio_uso)

        assert_equal(2, @servicio2.id)
        assert_equal("quirurgica", @servicio2.nombre)
        assert_equal(@quirofanos2, @servicio2.quirofanos)
        assert_equal(@personal2, @servicio2.personal)
        assert_equal(700.0, @servicio2.precio_uso)
    end

    def test_totales_globales
        assert_equal(3, Sanitarios::ServicioQuirurgico.total_quirofanos)
        assert_equal(3, Sanitarios::ServicioQuirurgico.total_personal)
    end

    def test_numero_quirofanos_y_personal_por_servicio
        assert_equal(2, @servicio1.numero_quirofanos)
        assert_equal(2, @servicio1.cantidad_personal)
        assert_equal(1, @servicio2.numero_quirofanos)
        assert_equal(1, @servicio2.cantidad_personal)
    end

    def test_to_s
        salida = @servicio1.to_s
        assert(salida.include?("quirurgica"))
        for q in @quirofanos1
            assert(salida.include?(q))
        end
        for p in @personal1
            assert(salida.include?(p))
        end
        assert(salida.include?("154.8"))
    end

    def test_manejo_errores_tipos_y_nombre
        assert_raise(TypeError) { Sanitarios::ServicioQuirurgico.new("uno", "Cirugia General", [], [], 100.0) }
        assert_raise(TypeError) { Sanitarios::ServicioQuirurgico.new(1, 123, [], [], 100.0) }
        assert_raise(TypeError) { Sanitarios::ServicioQuirurgico.new(1, "Cirugia General", "no_array", [], 100.0) }
        assert_raise(TypeError) { Sanitarios::ServicioQuirurgico.new(1, "Cirugia General", [], "no_array", 100.0) }
    end

    def test_igualdad_servicio_quirurgico_mismo_valor
        s1 = Sanitarios::ServicioQuirurgico.new(1, "residencial", ["A"], ["Pedro"], 100.0)
        s2 = Sanitarios::ServicioQuirurgico.new(1, "residencial", ["A"], ["Pedro"], 100.0)
        assert(s1 ==s2)
    end

    def test_igualdad_servicio_quirurgico_diferente
        s1 = Sanitarios::ServicioQuirurgico.new(3, "residencial", ["B"], ["Pedro"], 100.0)
        s2 = Sanitarios::ServicioQuirurgico.new(3, "residencial", ["A"], ["Pedro"], 100.0)
        assert(!(s1 == s2))
    end

    def test_cantidad_personal_turno
        cirujano = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
        personal = Sanitarios::Personal.new(1, "Juan Pérez", "Mañana")
        asistente = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        otros = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        s = Sanitarios::ServicioQuirurgico.new(3, "residencial", ["B"], [cirujano, personal, asistente, otros], 100.0)
        assert_equal(3, s.cantidad_personal_turno("Mañana"))
    end

    def test_estados_quirofano
        estados = ["Disponible", "Ocupado"]
        equipo = ["Cirujano", "Anestesiologo"]
        funcional = Sanitarios::Funcional.new(1, "Disponible", equipo, "Clase A", "Local")
        bioseguridad = Sanitarios::Bioseguridad.new(1, "Ocupado", equipo, "ISO 5", "Alta")
        s = Sanitarios::ServicioQuirurgico.new(3, "residencial", [funcional, bioseguridad], ["Pedro"], 100.0)
        assert_equal(estados, s.estado_quirofanos)
    end

    def test_comparable
        servicio1 = Sanitarios::ServicioQuirurgico.new(1, "Mayor A", [], [], 1000.0)
        servicio2 = Sanitarios::ServicioQuirurgico.new(2, "Mayor B", [], [], 1500.0)
        servicio3 = Sanitarios::ServicioQuirurgico.new(3, "Menor A", [], [], 500.0)
        
        assert(servicio1 < servicio2)
        assert(servicio2 > servicio1)

        assert(servicio1 <= servicio2)
        assert(servicio2 >= servicio1)
        
        assert(servicio1 > servicio3)
        assert(servicio3 < servicio1)

        assert(servicio1 >= servicio3)
        assert(servicio3 <= servicio1)
        
        servicio4 = Sanitarios::ServicioQuirurgico.new(1, "Mayor A", [], [], 1000.0)
        assert(servicio1 == servicio4)
        refute(servicio1 != servicio4)
    end

    def test_fusion_servicios_operador
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Anestesiologo"])
        
        p1 = Sanitarios::Personal.new(1, "Dr. A", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Dr. B", "Tarde")
        
        servicio1 = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", [q1], [p1], 1000.0)
        servicio2 = Sanitarios::ServicioQuirurgico.new(2, "Servicio B", [q2], [p2], 1500.0)
        
        servicio_fusionado = servicio1 + servicio2
        
        assert_equal(3, servicio_fusionado.id)
        assert_equal("Servicio A + Servicio B", servicio_fusionado.nombre)
        assert_equal(2, servicio_fusionado.numero_quirofanos)
        assert_equal(2, servicio_fusionado.cantidad_personal)
        assert_equal(1250.0, servicio_fusionado.precio_uso)
        
        assert_equal(1, servicio1.numero_quirofanos)
        assert_equal(1, servicio2.numero_quirofanos)
    end

    def test_disponibilidad_personal_quirofano_calculo_basico
        quirofanos = ["Q1", "Q2"]
        personal = ["P1", "P2", "P3"]
        
        servicio = Sanitarios::ServicioQuirurgico.new(100, "Test Funcional", quirofanos, personal, 1000.0)
        
        resultado = servicio.disponibilidad_personal_quirofano
        assert_equal(1.5, resultado) 
        assert_equal(quirofanos, servicio.quirofanos)
        assert_equal(personal, servicio.personal)
    end

    def test_disponibilidad_personal_quirofano_casos_borde
        servicio_sin_quirofanos = Sanitarios::ServicioQuirurgico.new(101, "Sin Quirófanos", [], ["P1", "P2"], 500.0)
        assert_equal(Float::INFINITY, servicio_sin_quirofanos.disponibilidad_personal_quirofano)
        
        servicio_sin_personal = Sanitarios::ServicioQuirurgico.new(102, "Sin Personal", ["Q1", "Q2", "Q3"], [], 800.0)
        assert_equal(0.0, servicio_sin_personal.disponibilidad_personal_quirofano)
        
        servicio_vacio = Sanitarios::ServicioQuirurgico.new(103, "Vacío", [], [], 0.0)
        assert_equal(Float::INFINITY, servicio_vacio.disponibilidad_personal_quirofano)
        
        servicio_alta = Sanitarios::ServicioQuirurgico.new(104, "Alta Disponibilidad", ["Q1"], ["P1", "P2", "P3", "P4", "P5"], 1200.0)
        assert_equal(5.0, servicio_alta.disponibilidad_personal_quirofano)
    end

    def test_disponibilidad_personal_quirofano_propiedades_funcionales
        servicio = Sanitarios::ServicioQuirurgico.new(105, "Propiedades Funcionales", ["Q1", "Q2", "Q3"], ["P1", "P2", "P3", "P4", "P5", "P6"], 1500.0)

        resultado1 = servicio.disponibilidad_personal_quirofano
        resultado2 = servicio.disponibilidad_personal_quirofano
        resultado3 = servicio.disponibilidad_personal_quirofano
        
        assert_equal(resultado1, resultado2)
        assert_equal(resultado2, resultado3)

        estado_inicial_quirofanos = servicio.quirofanos.dup
        estado_inicial_personal = servicio.personal.dup
        
        5.times { servicio.disponibilidad_personal_quirofano }
        
        assert_equal(estado_inicial_quirofanos, servicio.quirofanos)
        assert_equal(estado_inicial_personal, servicio.personal)
        
        assert_equal(2.0, resultado1)
        
        assert(resultado1.is_a?(Float))
    end


    def test_costo_relativo_por_quirofano_calculo_basico
        quirofanos = ["Q1", "Q2", "Q3"]
        personal = ["P1", "P2"]
        
        servicio = Sanitarios::ServicioQuirurgico.new(200, "Test Costo Quirófano", quirofanos, personal, 15000.0)

        resultado = servicio.costo_relativo_por_quirofano

        assert_equal(5000.0, resultado)

        assert_equal(15000.0, servicio.precio_uso)
        assert_equal(3, servicio.quirofanos.count)
    end

    def test_costo_relativo_por_quirofano_propiedades_funcionales
        servicio = Sanitarios::ServicioQuirurgico.new(206, "Propiedades Funcionales", ["Q1", "Q2"], ["P1", "P2", "P3"], 8400.0)
        
        resultados = Array.new(5) { servicio.costo_relativo_por_quirofano }
        
        resultados.each_cons(2) do |a, b|
            assert_equal(a, b)
        end
        
        resultado_esperado = 8400.0 / 2.0
        assert_equal(resultado_esperado, resultados.first)
        
        estado_inicial_precio = servicio.precio_uso
        estado_inicial_quirofanos = servicio.quirofanos.dup
        
        10.times { servicio.costo_relativo_por_quirofano }
        
        assert_equal(estado_inicial_precio, servicio.precio_uso)
        assert_equal(estado_inicial_quirofanos, servicio.quirofanos)
        
        assert(resultados.first.is_a?(Float))
    end

    def test_costo_relativo_por_quirofano_casos_borde
        servicio_sin_quirofanos = Sanitarios::ServicioQuirurgico.new(201, "Sin Quirófanos", [], ["P1"], 10000.0)
        assert_equal(Float::INFINITY, servicio_sin_quirofanos.costo_relativo_por_quirofano)
        
        servicio_precio_cero = Sanitarios::ServicioQuirurgico.new(202, "Precio Cero", ["Q1", "Q2"], ["P1", "P2"], 0.0)
        assert_equal(0.0, servicio_precio_cero.costo_relativo_por_quirofano)
        
        servicio_alto_costo = Sanitarios::ServicioQuirurgico.new(203, "Alto Costo", ["Q1"], ["P1"], 50000.0)
        assert_equal(50000.0, servicio_alto_costo.costo_relativo_por_quirofano)
        
        servicio_bajo_costo = Sanitarios::ServicioQuirurgico.new(204, "Bajo Costo", ["Q1", "Q2", "Q3", "Q4", "Q5"], ["P1", "P2", "P3"], 2500.0)
        assert_equal(500.0, servicio_bajo_costo.costo_relativo_por_quirofano)
        
        servicio_negativo = Sanitarios::ServicioQuirurgico.new(205, "Precio Negativo", ["Q1", "Q2"], ["P1"], -3000.0)
        assert_equal(-1500.0, servicio_negativo.costo_relativo_por_quirofano)
    end

    def test_costo_relativo_por_personal_calculo_basico
        quirofanos = ["Q1", "Q2"]
        personal = ["P1", "P2", "P3", "P4"]
        
        servicio = Sanitarios::ServicioQuirurgico.new(300, "Test Costo Personal", quirofanos, personal, 20000.0)

        resultado = servicio.costo_relativo_por_personal

        assert_equal(5000.0, resultado)

        assert_equal(20000.0, servicio.precio_uso)
        assert_equal(4, servicio.personal.count)
    end

    def test_costo_relativo_por_personal_casos_borde
        servicio_sin_personal = Sanitarios::ServicioQuirurgico.new(301, "Sin Personal", ["Q1", "Q2"], [], 10000.0)
        assert_equal(Float::INFINITY, servicio_sin_personal.costo_relativo_por_personal)
        
        servicio_precio_cero = Sanitarios::ServicioQuirurgico.new(302, "Precio Cero", ["Q1"], ["P1", "P2"], 0.0)
        assert_equal(0.0, servicio_precio_cero.costo_relativo_por_personal)
        
        servicio_alto_costo_personal = Sanitarios::ServicioQuirurgico.new(303, "Alto Costo Personal", ["Q1", "Q2"], ["P1"], 75000.0)
        assert_equal(75000.0, servicio_alto_costo_personal.costo_relativo_por_personal)
        
        servicio_bajo_costo_personal = Sanitarios::ServicioQuirurgico.new(304, "Bajo Costo Personal", ["Q1", "Q2", "Q3"], ["P1", "P2", "P3", "P4", "P5"], 1000.0)
        assert_equal(200.0, servicio_bajo_costo_personal.costo_relativo_por_personal)
        
        servicio_negativo_personal = Sanitarios::ServicioQuirurgico.new(305, "Precio Negativo Personal", ["Q1"], ["P1", "P2"], -6000.0)
        assert_equal(-3000.0, servicio_negativo_personal.costo_relativo_por_personal)
    end

    def test_costo_relativo_por_personal_propiedades_funcionales
        servicio = Sanitarios::ServicioQuirurgico.new(306, "Propiedades Funcionales Personal", ["Q1", "Q2", "Q3"], ["P1", "P2", "P3", "P4"], 36000.0)
        
        resultados = Array.new(5) { servicio.costo_relativo_por_personal }
        
        resultados.each_cons(2) do |a, b|
            assert_equal(a, b)
        end
        
        resultado_esperado = 36000.0 / 4.0
        assert_equal(resultado_esperado, resultados.first)
        
        estado_inicial_precio = servicio.precio_uso
        estado_inicial_personal = servicio.personal.dup
        
        10.times { servicio.costo_relativo_por_personal }
        
        assert_equal(estado_inicial_precio, servicio.precio_uso)
        assert_equal(estado_inicial_personal, servicio.personal)
        
        assert(resultados.first.is_a?(Float))
    end
end