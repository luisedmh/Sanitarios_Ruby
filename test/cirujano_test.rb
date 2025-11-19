require "test_helper"
require "sanitarios/cirujano"

module Sanitarios
    class CirujanoTest < Test::Unit::TestCase
        def setup
        @cirujano = Cirujano.new(1, "Dr. García", "Mañana", "General")
        end

        def test_inicializacion
            assert_equal(1, @cirujano.id)
            assert_equal("Dr. García", @cirujano.nombre)
            assert_equal("Mañana", @cirujano.turno)
            assert_equal("General", @cirujano.especialidad)
        end

        def test_metodos_existentes_instancia
            assert_respond_to(@cirujano, :id)
            assert_respond_to(@cirujano, :nombre)
            assert_respond_to(@cirujano, :turno)
            assert_respond_to(@cirujano, :especialidad)
            assert_respond_to(@cirujano, :to_s)
        end

        def test_getters
            assert_equal(1, @cirujano.id)
            assert_equal("Dr. García", @cirujano.nombre)
            assert_equal("Mañana", @cirujano.turno)
            assert_equal("General", @cirujano.especialidad)
        end

        def test_modulo
            assert(Module === Sanitarios)
        end

        def test_herencia
            assert(@cirujano.is_a?(Cirujano))
            assert(@cirujano.is_a?(Personal))
            assert(@cirujano.is_a?(Object))
            assert(@cirujano.is_a?(BasicObject))
        end

        def test_to_s
            salida = @cirujano.to_s
            assert(salida.include?("1"))
            assert(salida.include?("Dr. García"))
            assert(salida.include?("Mañana"))
            assert(salida.include?("General"))
        end

        def test_manejo_errores
            assert_raise(TypeError) { Cirujano.new("uno", "Ana", "Tarde", "General") }
            assert_raise(TypeError) { Cirujano.new(2, 123, "Tarde", "General") }
            assert_raise(TypeError) { Cirujano.new(3, "Ana", 456, "General") }
            assert_raise(TypeError) { Cirujano.new(4, "Ana", "Tarde", 789) }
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
            c1 = Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
            c2 = Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
            assert(c1 == c2)
        end

        def test_igualdad_mismos_objetos_diferentes_datos
            c1 = Cirujano.new(1, "Dr. López", "Mañana", "neurocirugía")
            c2 = Cirujano.new(1, "Dr. López", "Mañana", "traumatología")
            assert(!(c1 == c2))
        end
    end
end
