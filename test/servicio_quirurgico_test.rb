require "test_helper"
require "sanitarios/servicio_quirurgico"
require "sanitarios/utiles"

module Sanitarios
    class ServicioQuirurgicoTest < Test::Unit::TestCase
        def setup
            ServicioQuirurgico.class_variable_set(:@@total_quirofanos, 0)
            ServicioQuirurgico.class_variable_set(:@@total_personal, 0)

            @quirofanos1 = ["Q1", "Q2"]
            @personal1 = ["Cirujano", "Anestesiologo"]
            @servicio1 = ServicioQuirurgico.new(1, "Cirugia General", @quirofanos1, @personal1)

            @quirofanos2 = ["Q3"]
            @personal2 = ["Asistente"]
            @servicio2 = ServicioQuirurgico.new(2, "Cirugia Cardiaca", @quirofanos2, @personal2)
        end

        def test_inicializacion
            assert_equal(1, @servicio1.id)
            assert_equal("Cirugia General", @servicio1.nombre)
            assert_equal(@quirofanos1, @servicio1.quirofanos)
            assert_equal(@personal1, @servicio1.personal)
        end

        def test_modulo
            assert(Module === Sanitarios)
        end

        def test_herencia
            assert(@servicio1.is_a?(ServicioQuirurgico))
            assert(@servicio1.is_a?(Object))
            assert(@servicio1.is_a?(BasicObject))
        end

        def test_metodos_existentes_instancia
            assert_respond_to(@servicio1, :numero_quirofanos)
            assert_respond_to(@servicio1, :cantidad_personal)
            assert_respond_to(@servicio1, :to_s)
        end

        def test_metodos_existentes_clase
            assert_respond_to(ServicioQuirurgico, :total_quirofanos)
            assert_respond_to(ServicioQuirurgico, :total_personal)
        end

        def test_getters_basicos
            assert_equal(1, @servicio1.id)
            assert_equal("Cirugia General", @servicio1.nombre)
            assert_equal(@quirofanos1, @servicio1.quirofanos)
            assert_equal(@personal1, @servicio1.personal)

            assert_equal(2, @servicio2.id)
            assert_equal("Cirugia Cardiaca", @servicio2.nombre)
            assert_equal(@quirofanos2, @servicio2.quirofanos)
            assert_equal(@personal2, @servicio2.personal)
        end

        def test_totales_globales
            assert_equal(3, ServicioQuirurgico.total_quirofanos)
            assert_equal(3, ServicioQuirurgico.total_personal)
        end

        def test_numero_quirofanos_y_personal_por_servicio
            assert_equal(2, @servicio1.numero_quirofanos)
            assert_equal(2, @servicio1.cantidad_personal)
            assert_equal(1, @servicio2.numero_quirofanos)
            assert_equal(1, @servicio2.cantidad_personal)
        end

        def test_to_s
            salida = @servicio1.to_s
            assert(salida.include?("Cirugia General"))
            for q in @quirofanos1
                assert(salida.include?(q))
            end
            for p in @personal1
                assert(salida.include?(p))
            end
        end
    end
end
