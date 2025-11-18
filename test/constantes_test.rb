require "test_helper"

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

	def test_constantes_existen
		assert(defined?(@mod::AMBULATORIA))
		assert(defined?(@mod::EMERGENCIA))
		assert(defined?(@mod::QUIRURGICA))
		assert(defined?(@mod::HOSPITALIZACION))
		assert(defined?(@mod::DOMICILIARIA))
		assert(defined?(@mod::RESIDENCIAL))
	end

	def test_valores_correctos
		assert(@mod::AMBULATORIA == "ambulatoria")
		assert(@mod::EMERGENCIA == "emergencia")
		assert(@mod::QUIRURGICA == "quirurgica")
		assert(@mod::HOSPITALIZACION == "hospitalizacion")
		assert(@mod::DOMICILIARIA == "domiciliaria")
		assert(@mod::RESIDENCIAL == "residencial")
	end

	def test_constantes_son_strings
		assert(@mod::AMBULATORIA.class == String)
		assert(@mod::EMERGENCIA.class == String)
		assert(@mod::QUIRURGICA.class == String)
		assert(@mod::HOSPITALIZACION.class == String)
		assert(@mod::DOMICILIARIA.class == String)
		assert(@mod::RESIDENCIAL.class == String)
  	end
end
