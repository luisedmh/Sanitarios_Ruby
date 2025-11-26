# test/constantes_test.rb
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
    
    def test_existen_constantes_individuales
        assert(defined?(@mod::AMBULATORIA))
        assert(defined?(@mod::EMERGENCIA))
        assert(defined?(@mod::QUIRURGICA))
        assert(defined?(@mod::HOSPITALIZACION))
        assert(defined?(@mod::DOMICILIARIA))
        assert(defined?(@mod::RESIDENCIAL))
    end

    def test_constantes_son_symbols
        assert(Symbol === @mod::AMBULATORIA)
        assert(Symbol === @mod::EMERGENCIA)
        assert(Symbol === @mod::QUIRURGICA)
        assert(Symbol === @mod::HOSPITALIZACION)
        assert(Symbol === @mod::DOMICILIARIA)
        assert(Symbol === @mod::RESIDENCIAL)
    end

    def test_valores_correctos_de_constantes
        assert_equal(:ambulatoria, @mod::AMBULATORIA)
        assert_equal(:emergencia, @mod::EMERGENCIA)
        assert_equal(:quirurgica, @mod::QUIRURGICA)
        assert_equal(:hospitalizacion, @mod::HOSPITALIZACION)
        assert_equal(:domiciliaria, @mod::DOMICILIARIA)
        assert_equal(:residencial, @mod::RESIDENCIAL)
    end
end