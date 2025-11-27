require "test_helper"
require "sanitarios/cirujano"


class CirujanoTest < Test::Unit::TestCase
    def setup
        @cirujano = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
    end

    def test_inicializacion
        assert(@cirujano.instance_of?(Sanitarios::Cirujano))
        assert_equal(1, @cirujano.id)
        assert_equal("Dr. García", @cirujano.nombre)
        assert_equal("Mañana", @cirujano.turno)
        assert_equal("General", @cirujano.especialidad)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@cirujano, :id)
        assert_respond_to(@cirujano, :nombre)
        assert_respond_to(@cirujano, :turno)
        assert_respond_to(@cirujano, :especialidad)
        assert_respond_to(@cirujano, :to_s)
    end

    def test_getters
        assert_equal(1, @cirujano.id)
        assert_equal("Dr. García", @cirujano.nombre)
        assert_equal("Mañana", @cirujano.turno)
        assert_equal("General", @cirujano.especialidad)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@cirujano.is_a?(Sanitarios::Cirujano))
        assert(@cirujano.is_a?(Sanitarios::Personal))
        assert(@cirujano.is_a?(Object))
        assert(@cirujano.is_a?(BasicObject))
        assert(@cirujano.is_a?(Comparable))
    end

    def test_to_s
        salida = @cirujano.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Dr. García"))
        assert(salida.include?("Mañana"))
        assert(salida.include?("General"))
    end

    def test_manejo_errores
        assert_raise(TypeError) { Sanitarios::Cirujano.new("uno", "Ana", "Tarde", "General") }
        assert_raise(TypeError) { Sanitarios::Cirujano.new(2, 123, "Tarde", "General") }
        assert_raise(TypeError) { Sanitarios::Cirujano.new(3, "Ana", 456, "General") }
        assert_raise(TypeError) { Sanitarios::Cirujano.new(4, "Ana", "Tarde", 789) }
    end

    def test_igualdad_diferentes_objetos_mismos_datos
        a = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        c = Sanitarios::Cirujano.new(1, "Dr. López", "Tarde", "neurocirugía")
        assert(a == c)
    end

    def test_igualdad_diferentes_objetos_diferentes_datos
        a = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        c = Sanitarios::Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
        assert(!(a == c))
    end

    def test_igualdad_mismos_objetos_mismos_datos
        c1 = Sanitarios::Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
        c2 = Sanitarios::Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
        assert(c1 == c2)
    end

    def test_igualdad_mismos_objetos_diferentes_datos
        c1 = Sanitarios::Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
        c2 = Sanitarios::Cirujano.new(1, "Dr. López", "Mañana", "traumatología")
        assert(!(c1 == c2))
    end

    def test_cirujano_comparable
        c1 = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
        c2 = Sanitarios::Cirujano.new(2, "Dra. Martínez", "Tarde", "Cardiovascular")
        c3 = Sanitarios::Cirujano.new(3, "Dr. López", "Noche", "Neurologia")
        
        assert(c1 < c2)
        assert(c2 > c1)
        assert(c3 > c2)
        
        c4 = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
        assert(c1 == c4)
        assert(c1 <= c4)
        assert(c1 >= c4)
    end

    def test_polimorfismo_igualdad_cirujano
        personal_base = Sanitarios::Personal.new(1, "Dr. García", "Mañana")
        cirujano1 = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
        cirujano2 = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "Cardiovascular")
        cirujano_mismo = Sanitarios::Cirujano.new(1, "Dr. García", "Mañana", "General")
        otros = Sanitarios::Otros.new(1, "Dr. García", "Mañana", "residente")
        
        assert(cirujano1 == personal_base)
        assert(cirujano1 == cirujano_mismo)
        refute(cirujano1 == cirujano2)
        assert(cirujano1 == otros)
        
        assert_respond_to(cirujano1, :==)
        assert_respond_to(personal_base, :==)
        assert_respond_to(cirujano2, :==)
        assert_respond_to(cirujano_mismo, :==)
        assert_respond_to(otros, :==)
    end
end

