require "test_helper"
require "sanitarios/constantes"

class TestConstantes < Test::Unit::TestCase
    def setup
        @mod = Sanitarios::Constantes
    end

    def test_sanitarios_es_modulo
        assert(Module === Sanitarios)
    end

    def test_constantes_es_modulo
        assert(Module === Sanitarios::Constantes)
    end

    def test_existe_array_servicios
        assert(defined?(@mod::SERVICIOS))
        assert(@mod::SERVICIOS.is_a?(Array))
    end

    def test_servicios_son_strings
        for s in @mod::SERVICIOS
            assert(String === s)
        end
    end

    def test_servicios_correctos
        assert(@mod::SERVICIOS.include?("ambulatoria"))
        assert(@mod::SERVICIOS.include?("emergencia"))
        assert(@mod::SERVICIOS.include?("quirurgica"))
        assert(@mod::SERVICIOS.include?("hospitalizacion"))
        assert(@mod::SERVICIOS.include?("domiciliaria"))
        assert(@mod::SERVICIOS.include?("residencial"))
    end
end
