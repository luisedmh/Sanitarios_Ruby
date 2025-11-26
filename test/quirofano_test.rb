require "test_helper"
require "sanitarios/quirofano"

class QuirofanoTest < Test::Unit::TestCase
    def setup
        @equipo = ["Cirujano", "Anestesiologo", "Asistente"]
        @quirofano = Sanitarios::Quirofano.new(1, "Disponible", @equipo)
    end

    def test_inicializacion
        assert(@quirofano.instance_of?(Sanitarios::Quirofano))
        assert_equal(1, @quirofano.id)
        assert_equal("Disponible", @quirofano.estado)
        assert_equal(@equipo, @quirofano.equipo_medico)
    end

    def test_variable_de_clase_existe
        assert(Sanitarios::Quirofano.class_variables.include?(:@@cantidad_quirofanos))
    end

    def test_metodo_de_clase_existe
        assert_respond_to(Sanitarios::Quirofano, :total_quirofanos)
        assert_respond_to(Sanitarios::Quirofano, :reset_total_quirofanos)
    end

    def test_incremento_contador
        Sanitarios::Quirofano.reset_total_quirofanos
        q1 = Sanitarios::Quirofano.new(1, "Q1", @equipo)
        q2 = Sanitarios::Quirofano.new(2, "Q2", @equipo)

        assert_equal(2, Sanitarios::Quirofano.total_quirofanos)
    end

    def test_reset_contador
        Sanitarios::Quirofano.reset_total_quirofanos
        assert_equal(0, Sanitarios::Quirofano.total_quirofanos)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@quirofano, :id)
        assert_respond_to(@quirofano, :estado)
        assert_respond_to(@quirofano, :equipo_medico)
        assert_respond_to(@quirofano, :to_s)
        assert_respond_to(@quirofano, :==)
    end
    
    def test_getters
        assert_equal(1, @quirofano.id)
        assert_equal("Disponible", @quirofano.estado)
        assert_equal(@equipo, @quirofano.equipo_medico)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@quirofano.is_a?(Sanitarios::Quirofano))
        assert(@quirofano.is_a?(Object))
        assert(@quirofano.is_a?(BasicObject))
    end

    def test_to_s
        salida = @quirofano.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Disponible"))
        for miembro in @equipo
            assert(salida.include?(miembro))
        end
    end

    def test_manejo_errores
        assert_raise(TypeError) { Sanitarios::Quirofano.new("uno", "Libre", []) }
        assert_raise(TypeError) { Sanitarios::Quirofano.new(1, 123, []) }
        assert_raise(TypeError) { Sanitarios::Quirofano.new(1, "Libre", "no_array") }
    end

    def test_igualdad_quirofano_mismo_valor
        q1 = Sanitarios::Quirofano.new(1, "Disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(1, "Disponible", ["Cirujano"])
        assert(q1 == q2)
    end

    def test_igualdad_quirofano_diferente
        q1 = Sanitarios::Quirofano.new(3, "Disponible", ["B"])
        q2 = Sanitarios::Quirofano.new(3, "Disponible", ["A"])
        assert(!(q1 == q2))
    end
end