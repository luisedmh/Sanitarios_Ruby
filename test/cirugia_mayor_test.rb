require "test_helper"
require "sanitarios/cirugia_mayor"
require "sanitarios/utiles"

class CirugiaMayotTest < Test::Unit::TestCase
    def setup
        @quirofanos1 = ["Q1", "Q2"]
        @personal1   = ["Cirujano", "Anestesiologo"]
        @cirugia_mayor1 = Sanitarios::CirugiaMayor.new(1, "quirurgica", @quirofanos1, @personal1)
    end

    def test_inicializacion
        assert(@cirugia_mayor1.instance_of?(Sanitarios::CirugiaMayor))
        assert_equal(1, @cirugia_mayor1.id)
        assert_equal("quirurgica", @cirugia_mayor1.nombre)
        assert_equal(@quirofanos1, @cirugia_mayor1.quirofanos)
        assert_equal(@cirugia_mayor1, @cirugia_mayor1.personal)
    end
    
end
