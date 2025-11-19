require "test_helper"
require "sanitarios/quirofano"

module Sanitarios
    class QuirofanoTest < Test::Unit::TestCase
        def setup
            @equipo = ["Cirujano", "Anestesiologo", "Asistente"]
            @quirofano = Quirofano.new(1, "Disponible", @equipo)
        end

        def test_inicializacion
            assert_equal(1, @quirofano.id)
            assert_equal("Disponible", @quirofano.estado)
            assert_equal(@equipo, @quirofano.equipo_medico)
        end

        def test_variable_de_clase_existe
            assert(Quirofano.class_variables.include?(:@@cantidad_quirofanos))
        end

        def test_metodo_de_clase_existe
            assert_respond_to(Quirofano, :total_quirofanos)
            assert_respond_to(Quirofano, :reset_total_quirofanos)
        end

        def test_incremento_contador
            Quirofano.reset_total_quirofanos
            q1 = Quirofano.new(1, "Q1", @equipo)
            q2 = Quirofano.new(2, "Q2", @equipo)

            assert_equal(2, Quirofano.total_quirofanos)
        end

        def test_reset_contador
            Quirofano.reset_total_quirofanos
            assert_equal(0, Quirofano.total_quirofanos)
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
            assert(@quirofano.is_a?(Quirofano))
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
            assert_raise(TypeError) { Quirofano.new("uno", "Libre", []) }
            assert_raise(TypeError) { Quirofano.new(1, 123, []) }
            assert_raise(TypeError) { Quirofano.new(1, "Libre", "no_array") }
        end

        def test_igualdad_quirofano_mismo_valor
            q1 = Quirofano.new(1, "Disponible", ["Cirujano"])
            q2 = Quirofano.new(1, "Disponible", ["Cirujano"])
            assert(q1 == q2)
        end

        def test_igualdad_quirofano_diferente
            q1 = Quirofano.new(3, "Disponible", ["B"])
            q2 = Quirofano.new(3, "Disponible", ["A"])
            assert(!(q1 == q2))
        end
    end
end
