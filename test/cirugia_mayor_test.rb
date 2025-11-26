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
    end
end
