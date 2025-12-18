# frozen_string_literal: true

require 'test_helper'
require 'sanitarios/dsl_quirurgico'

class DSLQuirurgicoTest < Test::Unit::TestCase
    def test_clase_existe
        assert(defined?(Sanitarios::DSLQuirurgico))
        assert(Sanitarios::DSLQuirurgico.is_a?(Class))
    end
    
    def test_herencia_de_object
        dsl = Sanitarios::DSLQuirurgico.new
        assert(dsl.is_a?(Object))
        assert(dsl.is_a?(BasicObject))
        assert_equal(Object, Sanitarios::DSLQuirurgico.superclass)
    end
    
    def test_initialize_acepta_bloque
        bloque_ejecutado = false
        
        dsl = Sanitarios::DSLQuirurgico.new do
        bloque_ejecutado = true
        end
        
        assert(bloque_ejecutado)
    end
    
    def test_initialize_sin_bloque
        dsl = Sanitarios::DSLQuirurgico.new
        refute_nil(dsl)
    end
    
    def test_metodos_dsl_existen
        dsl = Sanitarios::DSLQuirurgico.new
        
        assert_respond_to(dsl, :id)
        assert_respond_to(dsl, :tipo)
        assert_respond_to(dsl, :nombre)
        assert_respond_to(dsl, :precio)
        assert_respond_to(dsl, :equipamiento)
    end
    
    def test_id_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        id 100
        end
        
        estado = dsl.estado_interno
        assert_equal(100, estado[:id])
    end
    
    def test_tipo_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        tipo "cirugia mayor"
        end
        
        estado = dsl.estado_interno
        assert_equal("cirugia mayor", estado[:tipo])
    end
    
    def test_nombre_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        nombre "Unidad Quirúrgica LPP"
        end
        
        estado = dsl.estado_interno
        assert_equal("Unidad Quirúrgica LPP", estado[:nombre])
    end
    
    def test_precio_almacena_valor
        dsl = Sanitarios::DSLQuirurgico.new do
        precio 15000.0
        end
        
        estado = dsl.estado_interno
        assert_equal(15000.0, estado[:precio])
    end
    
    def test_estado_interno_devuelve_hash
        dsl = Sanitarios::DSLQuirurgico.new
        estado = dsl.estado_interno
        
        assert(estado.is_a?(Hash))
        assert(estado.key?(:id))
        assert(estado.key?(:tipo))
        assert(estado.key?(:nombre))
        assert(estado.key?(:precio))
    end
end