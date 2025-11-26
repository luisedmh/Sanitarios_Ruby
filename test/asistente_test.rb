require "test_helper"
require "sanitarios/asistente"


class AsistenteTest < Test::Unit::TestCase
    def setup
        @asistente = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
    end

    def test_inicializacion
        assert(@asistente.instance_of?(Sanitarios::Asistente))
        assert_equal(1, @asistente.id)
        assert_equal("Ana Pérez", @asistente.nombre)
        assert_equal("Mañana", @asistente.turno)
        assert_equal("primer asistente quirurgico", @asistente.especialidad)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@asistente, :id)
        assert_respond_to(@asistente, :nombre)
        assert_respond_to(@asistente, :turno)
        assert_respond_to(@asistente, :especialidad)
        assert_respond_to(@asistente, :to_s)
    end

    def test_getters
        assert_equal(1, @asistente.id)
        assert_equal("Ana Pérez", @asistente.nombre)
        assert_equal("Mañana", @asistente.turno)
        assert_equal("primer asistente quirurgico", @asistente.especialidad)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@asistente.is_a?(Sanitarios::Asistente))
        assert(@asistente.is_a?(Sanitarios::Personal))
        assert(@asistente.is_a?(Object))
        assert(@asistente.is_a?(BasicObject))
    end

    def test_to_s
        salida = @asistente.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Ana Pérez"))
        assert(salida.include?("Mañana"))
        assert(salida.include?("primer asistente quirurgico"))
    end

    def test_manejo_errores_tipo
        assert_raise(TypeError) { Sanitarios::Asistente.new(1, "Ana", "Tarde", 123) }
        assert_raise(TypeError) { Sanitarios::Asistente.new(1, "Ana", 456, "primer asistente quirurgico") }
        assert_raise(TypeError) { Sanitarios::Asistente.new("uno", "Ana", "Tarde", "primer asistente quirurgico") }
    end

    def test_manejo_errores_valor
        assert_raise(ArgumentError) { Sanitarios::Asistente.new(1, "Ana", "Tarde", "especialidad invalida") }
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
        a1 = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        a2 = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        assert(a1 == a2)
    end

    def test_igualdad_mismos_objetos_diferentes_datos
        a1 = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        a2 = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "tecnologo quirurgico")
        assert(!(a1 == a2))
    end

    def test_asistente_comparable
        as1 = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        as2 = Sanitarios::Asistente.new(2, "Carlos Ruiz", "Tarde", "tecnologo quirurgico")
        as3 = Sanitarios::Asistente.new(3, "María López", "Noche", "enfermero anestesista")
        
        assert(as1 < as2)
        assert(as2 > as1)
        assert(as3 > as2)
        
        as4 = Sanitarios::Asistente.new(1, "Ana Pérez", "Mañana", "primer asistente quirurgico")
        assert(as1 == as4)
        assert(as1 <= as4)
        assert(as1 >= as4)
    end
end

