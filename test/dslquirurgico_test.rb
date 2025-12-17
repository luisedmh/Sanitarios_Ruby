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
end