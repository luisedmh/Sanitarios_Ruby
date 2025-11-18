require "test_helper"
require "sanitarios/anestesiologo"

module Sanitarios
    class AnestesiologoTest < Test::Unit::TestCase
        def setup
        @anestesiologo = Anestesiologo.new(1, "Dr. López", "Tarde", "Anestesia General")
        end

        def test_inicializacion
            assert_equal(1, @anestesiologo.id)
            assert_equal("Dr. López", @anestesiologo.nombre)
            assert_equal("Tarde", @anestesiologo.turno)
            assert_equal("Anestesia General", @anestesiologo.especialidad)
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
            assert_equal("Anestesia General", @anestesiologo.especialidad)
        end

        def test_modulo
            assert(Module === Sanitarios)
        end

        def test_herencia
            assert(@anestesiologo.is_a?(Anestesiologo))
            assert(@anestesiologo.is_a?(Personal))
            assert(@anestesiologo.is_a?(Object))
            assert(@anestesiologo.is_a?(BasicObject))
        end

        def test_to_s
            salida = @anestesiologo.to_s
            assert(salida.include?("1"))
            assert(salida.include?("Dr. López"))
            assert(salida.include?("Tarde"))
            assert(salida.include?("Anestesia General"))
        end

        def test_manejo_errores
            assert_raise(TypeError) { Anestesiologo.new("uno", "Ana", "Tarde", "General") }
            assert_raise(TypeError) { Anestesiologo.new(2, 123, "Tarde", "General") }
            assert_raise(TypeError) { Anestesiologo.new(3, "Ana", 456, "General") }
            assert_raise(TypeError) { Anestesiologo.new(4, "Ana", "Tarde", 789) }
        end
    end
end
