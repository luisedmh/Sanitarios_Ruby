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

        def test_variable_de_clase_existe
            assert(Personal.class_variables.include?(:@@total_personal))
        end

        def test_metodo_de_clase_existe
            assert_respond_to(Personal, :total_personal)
            assert_respond_to(Personal, :reset_total_personal)
        end

        def test_incremento_contador
            Personal.reset_total_personal

            c = Cirujano.new(1, "Pepe", "Mañana", "General")
            a = Anestesiologo.new(2, "Ana", "Tarde", "administracion")

            assert_equal(2, Personal.total_personal)
        end

        def test_reset_contador
            Personal.reset_total_personal
            assert_equal(0, Personal.total_personal)
        end

        def test_metodos_existentes_instancia
            assert_respond_to(@personal, :id)
            assert_respond_to(@personal, :nombre)
            assert_respond_to(@personal, :turno)
            assert_respond_to(@personal, :to_s)
            assert_respond_to(@personal, :==)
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

        def test_igualdad_personal_mismo_valor
            p1 = Personal.new(1, "Ana", "Mañana")
            p2 = Personal.new(1, "Ana", "Mañana")
            assert(p1 == p2)
        end

        def test_personal_diferente
            p1 = Personal.new(1, "Ana", "Mañana")
            p2 = Personal.new(1, "Ana", "Tarde")
            assert(!(p1 == p2))
        end
    end
end
