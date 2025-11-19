require "test_helper"
require "sanitarios/anestesiologo"

module Sanitarios
    class AnestesiologoTest < Test::Unit::TestCase
        def setup
            @anestesiologo = Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
        end

        def test_inicializacion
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
            assert(salida.include?("administracion"))
        end

        def test_manejo_errores_tipos
            assert_raise(TypeError) { Anestesiologo.new("uno", "Ana", "Tarde", "administración") }
            assert_raise(TypeError) { Anestesiologo.new(2, 123, "Tarde", "administracion") }
            assert_raise(TypeError) { Anestesiologo.new(3, "Ana", 456, "administracion") }
            assert_raise(TypeError) { Anestesiologo.new(4, "Ana", "Tarde", 789) }
        end

        def test_manejo_errores_especialidad_invalida
            assert_raise(ArgumentError) { Anestesiologo.new(5, "Ana", "Tarde", "Anestesia General") }
            assert_raise(ArgumentError) { Anestesiologo.new(6, "Ana", "Tarde", "otra cosa") }
        end

        def test_igualdad_diferentes_objetos_mismos_datos
            a = Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
            c = Cirujano.new(1, "Dr. López", "Tarde", "neurocirugía")
            assert(a == c)
        end

        def test_igualdad_diferentes_objetos_diferentes_datos
            a = Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
            c = Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
            assert(!(a == c))
        end

        def test_igualdad_mismos_objetos_mismos_datos
            a1 = Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
            a2 = Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
            assert(a1 == a2)
        end

        def test_igualdad_mismos_objetos_diferentes_datos
            a1 = Anestesiologo.new(1, "Dr. López", "Tarde", "administracion")
            a2 = Anestesiologo.new(1, "Dr. López", "Tarde", "monitorizacion")
            assert(!(a1 == a2))
        end
    end
end
