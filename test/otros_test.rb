require "test_helper"
require "sanitarios/otros"

module Sanitarios
    class OtrosTest < Test::Unit::TestCase
        def setup
            @otros = Otros.new(1, "Juan Pérez", "Noche", "residente")
        end

        def test_inicializacion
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
            assert(@otros.is_a?(Otros))
            assert(@otros.is_a?(Personal))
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
            assert_raise(TypeError) { Otros.new(1, "Juan", "Tarde", 123) }
            assert_raise(TypeError) { Otros.new(1, "Juan", 456, "residente") }
            assert_raise(TypeError) { Otros.new("uno", "Juan", "Tarde", "residente") }
        end

        def test_manejo_errores_valor
            assert_raise(ArgumentError) { Otros.new(1, "Juan", "Tarde", "especialidad invalida") }
        end
    end
end
