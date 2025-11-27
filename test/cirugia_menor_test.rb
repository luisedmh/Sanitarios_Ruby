require "test_helper"
require "sanitarios/cirugia_menor"
require "sanitarios/utiles"

class CirugiaMayotTest < Test::Unit::TestCase
    def setup
        @quirofanos1 = ["Q1", "Q2"]
        @personal1   = ["Cirujano", "Anestesiologo"]
        @cirugia_menor1 = Sanitarios::CirugiaMenor.new(1, "quirurgica", @quirofanos1, @personal1, 500.0, 1, 2)
    end

    def test_inicializacion
        assert(@cirugia_menor1.instance_of?(Sanitarios::CirugiaMenor))
        assert_equal(1, @cirugia_menor1.id)
        assert_equal("quirurgica", @cirugia_menor1.nombre)
        assert_equal(@quirofanos1, @cirugia_menor1.quirofanos)
        assert_equal(@personal1, @cirugia_menor1.personal)
        assert_equal(1, @cirugia_menor1.numero_sistemas_anestesia_local)
        assert_equal(2, @cirugia_menor1.numero_monitores_simples)
    end

    def test_herencia
        assert(@cirugia_menor1.is_a?(Sanitarios::CirugiaMenor))
        assert(@cirugia_menor1.is_a?(Sanitarios::ServicioQuirurgico))
        assert(@cirugia_menor1.is_a?(Object))
        assert(@cirugia_menor1.is_a?(BasicObject))
        assert(@cirugia_menor1.is_a?(Comparable))
    end

    def test_getters
        assert_equal(1, @cirugia_menor1.id)
        assert_equal("quirurgica", @cirugia_menor1.nombre)
        assert_equal(@quirofanos1, @cirugia_menor1.quirofanos)
        assert_equal(@personal1, @cirugia_menor1.personal)
        assert_equal(1, @cirugia_menor1.numero_sistemas_anestesia_local)
        assert_equal(2, @cirugia_menor1.numero_monitores_simples)
    end

    def test_to_s
        salida = @cirugia_menor1.to_s
        assert(salida.include?("quirurgica"))
        for q in @quirofanos1
            assert(salida.include?(q))
        end
        for p in @personal1
            assert(salida.include?(p))
        end
        assert(salida.include?("500.0"))
        assert(salida.include?("Numero de sistemas anestesia local: 1"))
        assert(salida.include?("Numero de monitores simples: 2"))
    end

    def test_manejo_errores_tipos
        assert_raise(TypeError) { Sanitarios::CirugiaMenor.new(1, "Cirugia General", [], [], "uno", 2) }
        assert_raise(TypeError) { Sanitarios::CirugiaMenor.new(1, "Cirugia General", [], [], 1, "dos") }
    end

    def test_cantidad_personal_turno
        cirujano = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
        personal = Sanitarios::Personal.new(1, "Juan Pérez", "Mañana")
        asistente = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        otros = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        cm = Sanitarios::CirugiaMenor.new(3, "residencial", ["B"], [cirujano, personal, asistente, otros], 100.0, 1, 2)
        assert_equal(3, cm.cantidad_personal_turno("Mañana"))
    end

    def test_estados_quirofano
        estados = ["Disponible", "Ocupado"]
        equipo = ["Cirujano", "Anestesiologo"]
        funcional = Sanitarios::Funcional.new(1, "Disponible", equipo, "Clase A", "Local")
        bioseguridad = Sanitarios::Bioseguridad.new(1, "Ocupado", equipo, "ISO 5", "Alta")
        cm = Sanitarios::CirugiaMenor.new(3, "residencial", [funcional, bioseguridad], ["Pedro"], 100.0, 1, 2)
        assert_equal(estados, cm.estado_quirofanos)
    end

    def test_comparable
        cm1 = Sanitarios::CirugiaMenor.new(1, "Mayor A", [], [], 1000.0, 1, 2)
        cm2 = Sanitarios::CirugiaMenor.new(2, "Mayor B", [], [], 1500.0, 1, 2)
        cm3 = Sanitarios::CirugiaMenor.new(3, "Mayor A", [], [], 500.0, 1, 2)
        
        assert(cm1 < cm2)
        assert(cm2 > cm1)

        assert(cm1 <= cm2)
        assert(cm2 >= cm1)
        
        assert(cm1 > cm3)
        assert(cm3 < cm1)

        assert(cm1 >= cm3)
        assert(cm3 <= cm1)
        
        cm4 = Sanitarios::CirugiaMenor.new(1, "Mayor A", [], [], 1000.0, 1, 2)
        assert(cm1 == cm4)
        refute(cm1 != cm4)
    end

    def test_fusion_cirugia_menor_operador
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Anestesiologo"])
        
        p1 = Sanitarios::Personal.new(1, "Dr. A", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Dr. B", "Tarde")
        
        cm1 = Sanitarios::CirugiaMenor.new(1, "Cirugía Menor A", [q1], [p1], 500.0, 1, 2)
        cm2 = Sanitarios::CirugiaMenor.new(2, "Cirugía Menor B", [q2], [p2], 800.0, 1, 2)
        
        fusionado = cm1 + cm2
        
        assert_equal(3, fusionado.id)
        assert_equal("Cirugía Menor A + Cirugía Menor B", fusionado.nombre)
        assert_equal(2, fusionado.numero_quirofanos)
        assert_equal(2, fusionado.cantidad_personal)
        assert_equal(650.0, fusionado.precio_uso)
        assert_equal(2, fusionado.numero_sistemas_anestesia_local)
        assert_equal(4, fusionado.numero_monitores_simples)
    end

    def test_polimorfismo
        cm1 = Sanitarios::CirugiaMayor.new(1, "quirurgica", ["Q1", "Q2"], ["Cirujano", "Anestesiologo"], 500.0, 1, 2, 3, 4)
        cm2 = Sanitarios::CirugiaMenor.new(1, "quirurgica", [], ["Anestesiologo"], 500.0, 1, 2)
        cm3 = Sanitarios::CirugiaMenor.new(1, "Mayor A", [], [], 1000.0, 1, 2)
        s = Sanitarios::ServicioQuirurgico.new(1, "Mayor A", [], [], 1000.0)

        assert_respond_to(cm1, :+)
        assert_respond_to(cm2, :+)
        assert_respond_to(cm3, :+)
        assert_respond_to(s, :+)

        fusion1 = cm2 + cm1
        fusion2 = cm2 + cm3
        fusion3 = cm2 + s

        assert(fusion1.is_a?(Sanitarios::ServicioQuirurgico))
        assert(fusion2.is_a?(Sanitarios::CirugiaMenor))
        assert(fusion3.is_a?(Sanitarios::ServicioQuirurgico))
    end
end