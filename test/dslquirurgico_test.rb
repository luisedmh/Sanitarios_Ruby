require 'test_helper'
require 'sanitarios/dslquirurgico'

class DSLQuirurgicoTest < Test::Unit::TestCase
    def setup
        @id_servicio = 1
    end
    
    def test_clase_existe
        assert(defined?(Sanitarios::DSLQuirurgico))
        assert(Sanitarios::DSLQuirurgico.is_a?(Class))
    end

    def test_herencia_de_object
        dsl = Sanitarios::DSLQuirurgico.new(@id_servicio)
        assert(dsl.is_a?(Sanitarios::DSLQuirurgico))
        assert(dsl.is_a?(Object))
        assert(dsl.is_a?(BasicObject))
    end

    def test_initialize_acepta_id
        dsl = Sanitarios::DSLQuirurgico.new(@id_servicio)
        refute_nil(dsl)
        assert_respond_to(dsl, :estado_interno)
    end

    def test_initialize_acepta_bloque
        bloque_ejecutado = false
        
        dsl = Sanitarios::DSLQuirurgico.new(@id_servicio) do
        bloque_ejecutado = true
        end
        
        assert(bloque_ejecutado)
    end

    def test_metodos_dsl_existen
        dsl = Sanitarios::DSLQuirurgico.new(@id_servicio)
        
        assert_respond_to(dsl, :tipo)
        assert_respond_to(dsl, :nombre)
        assert_respond_to(dsl, :precio)
    end

    def test_estado_interno_devuelve_hash
        dsl = Sanitarios::DSLQuirurgico.new(@id_servicio)
        estado = dsl.estado_interno
        
        assert(estado.is_a?(Hash))
        assert_equal(@id_servicio, estado[:id])
        assert(estado.key?(:tipo))
        assert(estado.key?(:nombre))
        assert(estado.key?(:precio))
    end
end