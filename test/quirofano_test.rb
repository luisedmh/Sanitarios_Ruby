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

        def test_metodos_existentes_instancia
            assert_respond_to(@quirofano, :id)
            assert_respond_to(@quirofano, :estado)
            assert_respond_to(@quirofano, :equipo_medico)
            assert_respond_to(@quirofano, :to_s)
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
            assert_raise(TypeError) { Quirofano.new(2, "Ocupado", "No es un array") }
        end
    end
end
