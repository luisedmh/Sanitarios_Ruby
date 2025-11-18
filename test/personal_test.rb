require "test_helper"
require "sanitarios/personal"

module Sanitarios
    class PersonalTest < Test::Unit::TestCase
        def setup
            @personal = Personal.new(1, "Juan Pérez", "Mañana")
        end

        def test_inicializacion
            assert_equal(1, @personal.id)
            assert_equal("Juan Pérez", @personal.nombre)
            assert_equal("Mañana", @personal.turno)
        end

        def test_metodos_existentes_instancia
            assert_respond_to(@personal, :id)
            assert_respond_to(@personal, :nombre)
            assert_respond_to(@personal, :turno)
            assert_respond_to(@personal, :to_s)
        end
        
        def test_getters
            assert_equal(1, @personal.id)
            assert_equal("Juan Pérez", @personal.nombre)
            assert_equal("Mañana", @personal.turno)
        end

        def test_modulo
            assert(Module === Sanitarios)
        end

        def test_herencia
            assert(@personal.is_a?(Personal))
            assert(@personal.is_a?(Object))
            assert(@personal.is_a?(BasicObject))
        end

        def test_to_s
            salida = @personal.to_s
            assert(salida.include?("1"))
            assert(salida.include?("Juan Pérez"))
            assert(salida.include?("Mañana"))
        end

        def test_manejo_errores
            assert_raise(TypeError) { Personal.new("uno", "Ana", "Tarde") }
            assert_raise(TypeError) { Personal.new(2, 123, "Tarde") }
            assert_raise(TypeError) { Personal.new(3, "Ana", 456) }
        end
    end
end
