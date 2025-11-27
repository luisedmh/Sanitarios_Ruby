require "test_helper"
require "sanitarios/anestesiologo"


class AnestesiologoTest < Test::Unit::TestCase
    def setup
        @anestesiologo = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
    end

    def test_inicializacion
        assert(@anestesiologo.instance_of?(Sanitarios::Anestesiologo))
        assert_equal(1, @anestesiologo.id)
        assert_equal("Dr. López", @anestesiologo.nombre)
        assert_equal("Tarde", @anestesiologo.turno)
        assert_equal("administracion", @anestesiologo.especialidad)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@anestesiologo, :id)
        assert_respond_to(@anestesiologo, :nombre)
        assert_respond_to(@anestesiologo, :turno)
        assert_respond_to(@anestesiologo, :especialidad)
        assert_respond_to(@anestesiologo, :to_s)
    end

    def test_getters
        assert_equal(1, @anestesiologo.id)
        assert_equal("Dr. López", @anestesiologo.nombre)
        assert_equal("Tarde", @anestesiologo.turno)
        assert_equal("administracion", @anestesiologo.especialidad)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@anestesiologo.is_a?(Sanitarios::Anestesiologo))
        assert(@anestesiologo.is_a?(Sanitarios::Personal))
        assert(@anestesiologo.is_a?(Object))
        assert(@anestesiologo.is_a?(BasicObject))
        assert(@anestesiologo.is_a?(Comparable))
    end

    def test_to_s
        salida = @anestesiologo.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Dr. López"))
        assert(salida.include?("Tarde"))
        assert(salida.include?("administracion"))
    end

    def test_manejo_errores_tipos
        assert_raise(TypeError) { Sanitarios::Anestesiologo.new("uno", "Ana", "Tarde", "administración") }
        assert_raise(TypeError) { Sanitarios::Anestesiologo.new(2, 123, "Tarde", "administracion") }
        assert_raise(TypeError) { Sanitarios::Anestesiologo.new(3, "Ana", 456, "administracion") }
        assert_raise(TypeError) { Sanitarios::Anestesiologo.new(4, "Ana", "Tarde", 789) }
    end

    def test_manejo_errores_especialidad_invalida
        assert_raise(ArgumentError) { Sanitarios::Anestesiologo.new(5, "Ana", "Tarde", "Anestesia General") }
        assert_raise(ArgumentError) { Sanitarios::Anestesiologo.new(6, "Ana", "Tarde", "otra cosa") }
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
        a1 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        a2 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        assert(a1 == a2)
    end

    def test_igualdad_mismos_objetos_diferentes_datos
        a1 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        a2 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "monitorizacion")
        assert(!(a1 == a2))
    end

    def test_anestesiologo_comparable
        a1 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        a2 = Sanitarios::Anestesiologo.new(2, "Dr. Martínez", "Mañana", "monitorizacion")
        a3 = Sanitarios::Anestesiologo.new(3, "Dra. García", "Noche", "administracion")
        
        assert(a1 < a2)
        assert(a2 > a1)
        assert(a3 > a2)
        
        a4 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        assert(a1 == a4)
        assert(a1 <= a4)
        assert(a1 >= a4)
    end

    def test_polimorfismo_igualdad_anestesiologo
        personal_base = Sanitarios::Personal.new(1, "Dr. López", "Tarde")
        anest1 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        anest2 = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "monitorizacion")
        anest_mismo = Sanitarios::Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        asistente = Sanitarios::Asistente.new(1, "Dr. López", "Tarde", "primer asistente quirurgico")
        
        assert(anest1 == personal_base)
        assert(anest1 == anest_mismo)
        refute(anest1 == anest2)
        assert(anest1 == asistente)
        
        assert_respond_to(anest1, :==)
        assert_respond_to(personal_base, :==)
        assert_respond_to(anest2, :==)
        assert_respond_to(anest_mismo, :==)
        assert_respond_to(asistente, :==)
    end
end

