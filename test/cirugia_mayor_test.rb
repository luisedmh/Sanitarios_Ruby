require "test_helper"
require "sanitarios/cirugia_mayor"
require "sanitarios/utiles"

class CirugiaMayorTest < Test::Unit::TestCase
    def setup
        @quirofanos1 = ["Q1", "Q2"]
        @personal1   = ["Cirujano", "Anestesiologo"]
        @cirugia_mayor1 = Sanitarios::CirugiaMayor.new(1, "quirurgica", @quirofanos1, @personal1, 500.0, 1, 2, 3, 4)
    end

    def test_inicializacion
        assert(@cirugia_mayor1.instance_of?(Sanitarios::CirugiaMayor))
        assert_equal(1, @cirugia_mayor1.id)
        assert_equal("quirurgica", @cirugia_mayor1.nombre)
        assert_equal(@quirofanos1, @cirugia_mayor1.quirofanos)
        assert_equal(@personal1, @cirugia_mayor1.personal)
        assert_equal(1, @cirugia_mayor1.numero_sistemas_avanzados_anestesia_general)
        assert_equal(2, @cirugia_mayor1.numero_monitores_multiparametro)
        assert_equal(3, @cirugia_mayor1.numero_equipos_reanimacion)
        assert_equal(4, @cirugia_mayor1.numero_ventiladores_mecanicos)
    end

    def test_getters_basicos
        assert_equal(1, @cirugia_mayor1.id)
        assert_equal("quirurgica", @cirugia_mayor1.nombre)
        assert_equal(@quirofanos1, @cirugia_mayor1.quirofanos)
        assert_equal(@personal1, @cirugia_mayor1.personal)
        assert_equal(1, @cirugia_mayor1.numero_sistemas_avanzados_anestesia_general)
        assert_equal(2, @cirugia_mayor1.numero_monitores_multiparametro)
        assert_equal(3, @cirugia_mayor1.numero_equipos_reanimacion)
        assert_equal(4, @cirugia_mayor1.numero_ventiladores_mecanicos)
    end

    def test_herencia
        assert(@cirugia_mayor1.is_a?(Sanitarios::CirugiaMayor))
        assert(@cirugia_mayor1.is_a?(Sanitarios::ServicioQuirurgico))
        assert(@cirugia_mayor1.is_a?(Object))
        assert(@cirugia_mayor1.is_a?(BasicObject))
        assert(@cirugia_mayor1.is_a?(Comparable))
    end

    def test_to_s
        salida = @cirugia_mayor1.to_s
        assert(salida.include?("quirurgica"))
        for q in @quirofanos1
            assert(salida.include?(q))
        end
        for p in @personal1
            assert(salida.include?(p))
        end
        assert(salida.include?("500.0"))
        assert(salida.include?("Numero de sistemas avanzados de anestesia general: 1"))
        assert(salida.include?("Numero de monitores multiparametro: 2"))
        assert(salida.include?("Numero de equipos de reanimacion: 3"))
        assert(salida.include?("Numero de ventiladores mecanicos: 4"))
    end

    def test_manejo_errores_tipos_y_nombre
        assert_raise(TypeError) { Sanitarios::CirugiaMayor.new(1, "Cirugia General", [], [], "uno", 2, 3, 4) }
        assert_raise(TypeError) { Sanitarios::CirugiaMayor.new(1, "Cirugia General", [], [], 1, "dos", 3, 4) }
        assert_raise(TypeError) { Sanitarios::CirugiaMayor.new(1, "Cirugia General", [], [], 1, 2, "tres", 4) }
        assert_raise(TypeError) { Sanitarios::CirugiaMayor.new(1, "Cirugia General", [], [], 1, 2, 3, "cuatro") }
    end

    def test_cantidad_personal_turno
        cirujano = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
        personal = Sanitarios::Personal.new(1, "Juan Pérez", "Mañana")
        asistente = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        otros = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        cm = Sanitarios::CirugiaMayor.new(3, "residencial", ["B"], [cirujano, personal, asistente, otros], 100.0, 1, 2, 3, 4)
        assert_equal(3, cm.cantidad_personal_turno("Mañana"))
    end

    def test_estados_quirofano
        estados = ["Disponible", "Ocupado"]
        equipo = ["Cirujano", "Anestesiologo"]
        funcional = Sanitarios::Funcional.new(1, "Disponible", equipo, "Clase A", "Local")
        bioseguridad = Sanitarios::Bioseguridad.new(1, "Ocupado", equipo, "ISO 5", "Alta")
        cm = Sanitarios::CirugiaMayor.new(3, "residencial", [funcional, bioseguridad], ["Pedro"], 100.0, 1, 2, 3, 4)
        assert_equal(estados, cm.estado_quirofanos)
    end

    def test_comparable
        cm1 = Sanitarios::CirugiaMayor.new(1, "Mayor A", [], [], 1000.0, 1, 2, 3, 4)
        cm2 = Sanitarios::CirugiaMayor.new(2, "Mayor B", [], [], 1500.0, 1, 2, 3, 4)
        cm3 = Sanitarios::CirugiaMayor.new(3, "Mayor A", [], [], 500.0, 1, 2, 3, 4)
        
        assert(cm1 < cm2)
        assert(cm2 > cm1)

        assert(cm1 <= cm2)
        assert(cm2 >= cm1)
        
        assert(cm1 > cm3)
        assert(cm3 < cm1)

        assert(cm1 >= cm3)
        assert(cm3 <= cm1)
        
        cm4 = Sanitarios::CirugiaMayor.new(1, "Mayor A", [], [], 1000.0, 1, 2, 3, 4)
        assert(cm1 == cm4)
        refute(cm1 != cm4)
    end

    def test_fusion_cirugia_mayor_operador
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Anestesiologo"])
        
        p1 = Sanitarios::Personal.new(1, "Dr. A", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Dr. B", "Tarde")
        
        cm1 = Sanitarios::CirugiaMayor.new(1, "Cirugía Mayor A", [q1], [p1], 2000.0, 1, 2, 3, 4)
        cm2 = Sanitarios::CirugiaMayor.new(2, "Cirugía Mayor B", [q2], [p2], 2500.0, 1, 2, 3, 4)
        
        fusionado = cm1 + cm2
        
        assert_equal(3, fusionado.id)
        assert_equal("Cirugía Mayor A + Cirugía Mayor B", fusionado.nombre)
        assert_equal(2, fusionado.numero_quirofanos)
        assert_equal(2, fusionado.cantidad_personal)
        assert_equal(2250.0, fusionado.precio_uso)
        assert_equal(2, fusionado.numero_sistemas_avanzados_anestesia_general)
        assert_equal(4, fusionado.numero_monitores_multiparametro)
        assert_equal(6, fusionado.numero_equipos_reanimacion)
        assert_equal(8, fusionado.numero_ventiladores_mecanicos)
    end

    def test_polimorfismo
        cm1 = Sanitarios::CirugiaMayor.new(1, "quirurgica", ["Q1", "Q2"], ["Cirujano", "Anestesiologo"], 500.0, 1, 2, 3, 4)
        cm2 = Sanitarios::CirugiaMenor.new(1, "quirurgica", [], ["Anestesiologo"], 500.0, 1, 2)
        cm3 = Sanitarios::CirugiaMayor.new(1, "Mayor A", [], [], 1000.0, 1, 2, 3, 4)
        s = Sanitarios::ServicioQuirurgico.new(1, "Mayor A", [], [], 1000.0)

        assert_respond_to(cm1, :+)
        assert_respond_to(cm2, :+)
        assert_respond_to(cm3, :+)
        assert_respond_to(s, :+)

        fusion1 = cm1 + cm2
        fusion2 = cm1 + cm3
        fusion3 = cm1 + s

        assert(fusion1.is_a?(Sanitarios::ServicioQuirurgico))
        assert(fusion2.is_a?(Sanitarios::CirugiaMayor))
        assert(fusion3.is_a?(Sanitarios::ServicioQuirurgico))
    end
end
