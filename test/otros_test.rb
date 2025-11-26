require "test_helper"
require "sanitarios/otros"

class OtrosTest < Test::Unit::TestCase
    def setup
        @otros = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
    end

    def test_inicializacion
        assert(@otros.instance_of?(Sanitarios::Otros))
        assert_equal(1, @otros.id)
        assert_equal("Juan Pérez", @otros.nombre)
        assert_equal("Noche", @otros.turno)
        assert_equal("residente", @otros.especialidad)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@otros, :id)
        assert_respond_to(@otros, :nombre)
        assert_respond_to(@otros, :turno)
        assert_respond_to(@otros, :especialidad)
        assert_respond_to(@otros, :to_s)
    end

    def test_getters
        assert_equal(1, @otros.id)
        assert_equal("Juan Pérez", @otros.nombre)
        assert_equal("Noche", @otros.turno)
        assert_equal("residente", @otros.especialidad)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@otros.is_a?(Sanitarios::Otros))
        assert(@otros.is_a?(Sanitarios::Personal))
        assert(@otros.is_a?(Object))
        assert(@otros.is_a?(BasicObject))
    end

    def test_to_s
        salida = @otros.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Juan Pérez"))
        assert(salida.include?("Noche"))
        assert(salida.include?("residente"))
    end

    def test_manejo_errores_tipo
        assert_raise(TypeError) { Sanitarios::Otros.new(1, "Juan", "Tarde", 123) }
        assert_raise(TypeError) { Sanitarios::Otros.new(1, "Juan", 456, "residente") }
        assert_raise(TypeError) { Sanitarios::Otros.new("uno", "Juan", "Tarde", "residente") }
    end

    def test_manejo_errores_valor
        assert_raise(ArgumentError) { Sanitarios::Otros.new(1, "Juan", "Tarde", "especialidad invalida") }
    end

    def test_igualdad_diferentes_objetos_mismos_datos
        a = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        o = Sanitarios::Otros.new(1, "Ana Pérez", "Mañana", "enfermero cirulante")
        assert(a == o)
    end

    def test_igualdad_diferentes_objetos_diferentes_datos
        a = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        o = Sanitarios::Otros.new(1, "Ana Pérez", "Tarde", "enfermero cirulante")
        assert(!(a == o))
    end

    def test_igualdad_mismos_objetos_mismos_datos
        o1 = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        o2 = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        assert(o1 == o2)
    end

    def test_igualdad_mismos_objetos_diferentes_datos
        o1 = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        o2 = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "enfermero cirulante")
        assert(!(o1 == o2))
    end

    def test_otros_comparable
        o1 = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        o2 = Sanitarios::Otros.new(2, "Ana García", "Mañana", "enfermero cirulante")
        o3 = Sanitarios::Otros.new(3, "Luis López", "Tarde", "estudiante")
        
        assert(o1 < o2)
        assert(o2 > o1)
        assert(o3 > o2)
        
        o4 = Sanitarios::Otros.new(1, "Juan Pérez", "Noche", "residente")
        assert(o1 == o4)
        assert(o1 <= o4)
        assert(o1 >= o4)
    end
end