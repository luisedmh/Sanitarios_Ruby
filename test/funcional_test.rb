require "test_helper"
require "sanitarios/funcional"

module Sanitarios
    class FuncionalTest < Test::Unit::TestCase
        def setup
            @equipo = ["Cirujano", "Anestesiologo"]
            @funcional = Funcional.new(1, "Disponible", @equipo, "Clase A", "Local")
        end

        def test_inicializacion
            assert_equal(1, @funcional.id)
            assert_equal("Disponible", @funcional.estado)
            assert_equal(@equipo, @funcional.equipo_medico)
            assert_equal("Clase A", @funcional.tipo_invasion)
            assert_equal("Local", @funcional.tipo_anestesia)
        end

        def test_metodos_existentes_instancia
            assert_respond_to(@funcional, :id)
            assert_respond_to(@funcional, :estado)
            assert_respond_to(@funcional, :equipo_medico)
            assert_respond_to(@funcional, :tipo_invasion)
            assert_respond_to(@funcional, :tipo_anestesia)
            assert_respond_to(@funcional, :to_s)
        end

        def test_getters
            assert_equal(1, @funcional.id)
            assert_equal("Disponible", @funcional.estado)
            assert_equal(@equipo, @funcional.equipo_medico)
            assert_equal("Clase A", @funcional.tipo_invasion)
            assert_equal("Local", @funcional.tipo_anestesia)
        end

        def test_modulo
            assert(Module === Sanitarios)
        end

        def test_herencia
            assert(@funcional.is_a?(Funcional))
            assert(@funcional.is_a?(Quirofano))
            assert(@funcional.is_a?(Object))
            assert(@funcional.is_a?(BasicObject))
        end

        def test_to_s
            salida = @funcional.to_s
            assert(salida.include?("1"))
            assert(salida.include?("Disponible"))
            for miembro in @equipo
                assert(salida.include?(miembro))
            end
            assert(salida.include?("Clase A"))
            assert(salida.include?("Local"))
        end
        
        def test_manejo_errores
            assert_raise(TypeError) { Funcional.new(2, "Ocupado", ["Cirujano"], 123, "Local") }
            assert_raise(TypeError) { Funcional.new(2, "Ocupado", ["Cirujano"], "Clase B", 456) }
        end

        def test_igualdad_diferentes_objetos_mismos_datos
            b = Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")
            f = Funcional.new(2, "Ocupado", ["Cirujano"], "Clase A", "Local")
            assert(b == f)
        end

        def test_igualdad_diferentes_objetos_diferentes_datos
            b = Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")
            f = Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
            assert(!(b == f))
        end

        def test_igualdad_mismos_objetos_mismos_datos
            f1 = Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
            f2 = Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
            assert(f1 == f2)
        end

        def test_igualdad_mismos_objetos_diferentes_datos
            f1 = Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
            f2 = Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Total")
            assert(!(f1 == f2))
        end
    end
end
