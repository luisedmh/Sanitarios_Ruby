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
end