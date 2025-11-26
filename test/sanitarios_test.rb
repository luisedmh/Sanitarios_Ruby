require "test_helper"
require "sanitarios"

class SanitariosTest < Test::Unit::TestCase
    def test_total_quirofanos_servicios
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Anestesiologo"])
        q3 = Sanitarios::Quirofano.new(3, "mantenimiento", ["Asistente"])
        q4 = Sanitarios::Quirofano.new(4, "disponible", ["Enfermero"])
        
        servicio1 = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", [q1], [], 1000.0)
        servicio2 = Sanitarios::ServicioQuirurgico.new(2, "Servicio B", [q2, q3], [], 1500.0)
        servicio3 = Sanitarios::ServicioQuirurgico.new(3, "Servicio C", [q4], [], 800.0)
        
        servicios = [servicio1, servicio2, servicio3]
        total = Sanitarios::total_quirofanos_servicios(servicios)
        assert_equal(4, total) 
    end

    def test_total_quirofanos_servicios_vacio
        servicios = []
        total = Sanitarios::total_quirofanos_servicios(servicios)
        assert_equal(0, total)
    end

    def test_total_quirofanos_servicios_sin_quirofanos
        servicio1 = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", [], [], 1000.0)
        servicio2 = Sanitarios::ServicioQuirurgico.new(2, "Servicio B", [], [], 1500.0)
        
        servicios = [servicio1, servicio2]
        total = Sanitarios::total_quirofanos_servicios(servicios)
        assert_equal(0, total)
    end

    def test_total_quirofanos_servicios_tipos_mezclados
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        b1 = Sanitarios::Bioseguridad.new(1, "Disponible", ["Cirujano"], "ISO 5", "Alta")
        servicio_valido = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", [q1, b1], [], 1000.0)
        
        servicios = [servicio_valido, "no es un servicio", 123, nil]
        total = Sanitarios::total_quirofanos_servicios(servicios)
        
        assert_equal(2, total)
    end

    def test_total_personal_servicios
        p1 = Sanitarios::Personal.new(1, "Dr. García", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Dra. López", "Tarde")
        p3 = Sanitarios::Personal.new(3, "Dr. Martínez", "Noche")
        p4 = Sanitarios::Personal.new(4, "Enf. Rodríguez", "Mañana")
        p5 = Sanitarios::Personal.new(5, "Asistente Pérez", "Tarde")
        
        servicio1 = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", [], [p1, p2], 1000.0)
        servicio2 = Sanitarios::ServicioQuirurgico.new(2, "Servicio B", [], [p3, p4, p5], 1500.0)
        servicio3 = Sanitarios::ServicioQuirurgico.new(3, "Servicio C", [], [p1], 800.0)
        
        servicios = [servicio1, servicio2, servicio3]
        total = Sanitarios::total_personal_servicios(servicios)
        assert_equal(6, total)
    end

    def test_total_personal_servicios_vacio
        servicios = []
        total = Sanitarios::total_personal_servicios(servicios)
        assert_equal(0, total)
    end

    def test_total_personal_servicios_tipos_mezclados
        personal = [Sanitarios::Personal.new(1, "Dr. García", "Mañana")]
        servicio_valido = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", [], personal, 1000.0)
        
        servicios = [servicio_valido, "no es un servicio", 123, nil]
        total = Sanitarios::total_personal_servicios(servicios)
        
        assert_equal(1, total)
    end

    def test_total_personal_servicios_con_clases_derivadas
        p1 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        p2 = Sanitarios::Personal.new(2, "Dra. López", "Tarde")
        p3 = Sanitarios::Personal.new(3, "Dr. Martínez", "Noche")
        
        cirugia_mayor = Sanitarios::CirugiaMayor.new(1, "Cirugía Mayor", [], [p1, p2], 2000.0, 1, 2, 3, 4)
        cirugia_menor = Sanitarios::CirugiaMenor.new(2, "Cirugía Menor", [], [p3], 500.0, 1, 2)
        
        servicios = [cirugia_mayor, cirugia_menor]
        total = Sanitarios.total_personal_servicios(servicios)
        
        assert_equal(3, total)
    end

    def test_fusionar_servicios_base
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Anestesiologo"])
        
        p1 = Sanitarios::Personal.new(1, "Dr. A", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Dr. B", "Tarde")
        
        servicio1 = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", [q1], [p1], 1000.0)
        servicio2 = Sanitarios::ServicioQuirurgico.new(2, "Servicio B", [q2], [p2], 1500.0)
        
        fusionado = Sanitarios::fusionar_servicios(servicio1, servicio2)
        
        assert_equal(3, fusionado.id)
        assert_equal("Servicio A + Servicio B", fusionado.nombre)
        assert_equal(2, fusionado.numero_quirofanos)
        assert_equal(2, fusionado.cantidad_personal)
        assert_equal(1250.0, fusionado.precio_uso)
    end

    def test_fusionar_cirugia_mayor_metodo
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Anestesiologo"])
        
        p1 = Sanitarios::Personal.new(1, "Dr. A", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Dr. B", "Tarde")
        
        cm1 = Sanitarios::CirugiaMayor.new(1, "Cirugía Mayor A", [q1], [p1], 2000.0, 1, 2, 3, 4)
        cm2 = Sanitarios::CirugiaMayor.new(2, "Cirugía Mayor B", [q2], [p2], 2500.0, 1, 2, 3, 4)
        
        fusionado = Sanitarios::fusionar_servicios(cm1, cm2)
        
        assert_equal(3, fusionado.id)
        assert_equal("Cirugía Mayor A + Cirugía Mayor B", fusionado.nombre)
        assert_equal(2, fusionado.numero_quirofanos)
        assert_equal(2, fusionado.cantidad_personal)
        assert_equal(2250.0, fusionado.precio_uso)
    end

    def test_fusionar_cirugias_metodo
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Anestesiologo"])
        
        p1 = Sanitarios::Personal.new(1, "Dr. A", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Dr. B", "Tarde")
        
        cm1 = Sanitarios::CirugiaMayor.new(1, "Cirugía Mayor A", [q1], [p1], 2000.0, 1, 2, 3, 4)
        cm2 = Sanitarios::CirugiaMenor.new(2, "Cirugía Menor B", [q2], [p2], 2500.0, 1, 2)
        
        fusionado = Sanitarios::fusionar_servicios(cm1, cm2)
        
        assert_equal(3, fusionado.id)
        assert_equal("Cirugía Mayor A + Cirugía Menor B", fusionado.nombre)
        assert_equal(2, fusionado.numero_quirofanos)
        assert_equal(2, fusionado.cantidad_personal)
        assert_equal(2250.0, fusionado.precio_uso)
    end
end