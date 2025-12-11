# test/utiles_test.rb
require "test_helper"
require "sanitarios/utiles"

class UtilesTest < Test::Unit::TestCase
    def setup
        @array = ["a", "b", "c"]
        @array_vacio = []
    end

    def test_modulo
        assert(Module === Sanitarios)
        assert(Module === Sanitarios::Utiles)
    end

    def test_metodo_contar_existe
        assert_respond_to(Sanitarios::Utiles, :contar)
    end

    def test_metodo_pertenece_existe
        assert_respond_to(Sanitarios::Utiles, :pertenece)
    end

    def test_contar_correcto
        assert_equal(3, Sanitarios::Utiles.contar(@array))
    end

    def test_contar_vacio
        assert_equal(0, Sanitarios::Utiles.contar(@array_vacio))
    end

    def test_pertenece
        assert(Sanitarios::Utiles.pertenece("a", @array))
        assert(Sanitarios::Utiles.pertenece("c", @array))
    end

    def test_no_pertenece
        assert(!Sanitarios::Utiles.pertenece("z", @array))
        assert(!Sanitarios::Utiles.pertenece("z", @array_vacio))
    end

    def test_media_calculo_basico
        datos = [1.0, 2.0, 3.0, 4.0, 5.0]
        resultado = Sanitarios::Utilidades.media(datos)
        assert_equal(3.0, resultado)
    end

    def test_media_con_enteros
        datos = [10, 20, 30, 40, 50]
        resultado = Sanitarios::Utilidades.media(datos)
        assert_equal(30.0, resultado)
    end

    def test_media_array_vacio
        datos = []
        resultado = Sanitarios::Utilidades.media(datos)
        assert_equal(0.0, resultado)
    end

     def test_mediana_impar_elementos
        datos = [3, 1, 2]
        resultado = Sanitarios::Utilidades.mediana(datos)
        assert_equal(2.0, resultado)
    end

    def test_mediana_par_elementos
        datos = [4, 1, 3, 2]
        resultado = Sanitarios::Utilidades.mediana(datos)
        assert_equal(2.5, resultado)
    end

    def test_mediana_con_bloque_predicado
        datos = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
        
        resultado = Sanitarios::Utilidades.mediana(datos) { |x| x.even? }
        assert_equal(6.0, resultado)
        
        resultado = Sanitarios::Utilidades.mediana(datos) { |x| x > 5 }
        assert_equal(8.0, resultado)
    end

    def test_moda_un_valor_modal
        datos = [1, 2, 2, 3, 4]
        resultado = Sanitarios::Utilidades.moda(datos)
        assert_equal([2], resultado)
    end

    def test_moda_varios_valores_modales
        datos = [1, 1, 2, 2, 3]
        resultado = Sanitarios::Utilidades.moda(datos)
        assert_equal([1, 2], resultado.sort)
    end

    def test_moda_con_strings
        datos = ["rojo", "azul", "rojo", "verde", "azul", "rojo"]
        resultado = Sanitarios::Utilidades.moda(datos)
        assert_equal(["rojo"], resultado)
    end

    def test_maximo_basico
        datos = [1, 5, 3, 9, 2]
        resultado = Sanitarios::Utilidades.maximo(datos)
        assert_equal(9.0, resultado)
    end

    def test_maximo_un_elemento
        datos = [42]
        resultado = Sanitarios::Utilidades.maximo(datos)
        assert_equal(42.0, resultado)
    end

    def test_maximo_negativos
        datos = [-5, -1, -10, -3]
        resultado = Sanitarios::Utilidades.maximo(datos)
        assert_equal(-1.0, resultado)
    end

    def test_minimo_basico
        datos = [10, 5, 8, 3, 7]
        resultado = Sanitarios::Utilidades.minimo(datos)
        assert_equal(3.0, resultado)
    end

    def test_minimo_un_elemento
        datos = [42]
        resultado = Sanitarios::Utilidades.minimo(datos)
        assert_equal(42.0, resultado)
    end

    def test_minimo_negativos
        datos = [-5, -1, -10, -3]
        resultado = Sanitarios::Utilidades.minimo(datos)
        assert_equal(-10.0, resultado)
    end

    def test_desviacion_estandar_basica
        datos = [1, 2, 3, 4, 5]
        resultado = Sanitarios::Utilidades.desviacion_estandar(datos)
        assert_in_delta(1.4142, resultado, 0.0001)
    end

    def test_desviacion_estandar_un_elemento
        datos = [42]
        resultado = Sanitarios::Utilidades.desviacion_estandar(datos)
        assert_equal(0.0, resultado)
    end

    def test_desviacion_estandar_array_vacio
        datos = []
        resultado = Sanitarios::Utilidades.desviacion_estandar(datos)
        assert_equal(0.0, resultado)
    end

    def test_crear_calculadora_estadistica_clausura
        calculadora_media = Sanitarios::Utilidades.crear_calculadora_estadistica(:media)
        
        datos = [10, 20, 30, 40, 50]
        resultado = calculadora_media.call(datos)
        assert_equal(30.0, resultado)

        calculadora_mediana = Sanitarios::Utilidades.crear_calculadora_estadistica(:mediana)
        resultado_mediana = calculadora_mediana.call([1, 3, 2])
        assert_equal(2.0, resultado_mediana)

        calculadora_maximo = Sanitarios::Utilidades.crear_calculadora_estadistica(:maximo)
        resultado_maximo = calculadora_maximo.call([5, 1, 9, 3])
        assert_equal(9.0, resultado_maximo)

        calculadora_invalida = Sanitarios::Utilidades.crear_calculadora_estadistica(:invalida)
        assert_raise(ArgumentError) { calculadora_invalida.call([1, 2, 3]) }
    end

    def test_clausura_captura_contexto_calculadora
        tipo_estadistica = :media
        calculadora = Sanitarios::Utilidades.crear_calculadora_estadistica(tipo_estadistica)
        
        tipo_estadistica = :maximo
        
        resultado = calculadora.call([10, 20, 30])
        assert_equal(20.0, resultado)
        refute_equal(30.0, resultado)
    end

    def test_n_veces_clausura_simple
        por_cinco = Sanitarios::Utilidades.n_veces(5)
        
        assert_equal(15, por_cinco.call(3))
        assert_equal(25, por_cinco.call(5))
        assert_equal(50, por_cinco.call(10))
        
        por_dos_y_medio = Sanitarios::Utilidades.n_veces(2.5)
        assert_equal(7.5, por_dos_y_medio.call(3))
        assert_equal(12.5, por_dos_y_medio.call(5))
    end

    def test_punto_10_estadisticas_todos_indicadores_servicios
        servicio1 = Sanitarios::ServicioQuirurgico.new(1, "Servicio A", ["Q1"], ["P1", "P2"], 10000.0)
        servicio2 = Sanitarios::ServicioQuirurgico.new(2, "Servicio B", ["Q1", "Q2"], ["P1", "P2", "P3"], 20000.0)
        servicio3 = Sanitarios::ServicioQuirurgico.new(3, "Servicio C", ["Q1", "Q2", "Q3"], ["P1", "P2", "P3", "P4"], 30000.0)
        
        indicadores = [
            {
            disponibilidad: servicio1.disponibilidad_personal_quirofano,  # 2.0
            costo_quirofano: servicio1.costo_relativo_por_quirofano,      # 10000.0
            costo_personal: servicio1.costo_relativo_por_personal         # 5000.0
            },
            {
            disponibilidad: servicio2.disponibilidad_personal_quirofano,  # 1.5
            costo_quirofano: servicio2.costo_relativo_por_quirofano,      # 10000.0
            costo_personal: servicio2.costo_relativo_por_personal         # 6666.666...
            },
            {
            disponibilidad: servicio3.disponibilidad_personal_quirofano,  # 1.333...
            costo_quirofano: servicio3.costo_relativo_por_quirofano,      # 10000.0
            costo_personal: servicio3.costo_relativo_por_personal         # 7500.0
            }
        ]
        
        tipos = [:disponibilidad, :costo_quirofano, :costo_personal]
        
        tipos.each do |tipo|
            valores = indicadores.map { |ind| ind[tipo] }
            
            media_resultado = Sanitarios::Utilidades.media(valores)
            mediana_resultado = Sanitarios::Utilidades.mediana(valores)
            moda_resultado = Sanitarios::Utilidades.moda(valores)
            maximo_resultado = Sanitarios::Utilidades.maximo(valores)
            minimo_resultado = Sanitarios::Utilidades.minimo(valores)
            desviacion_resultado = Sanitarios::Utilidades.desviacion_estandar(valores)
            
            refute(media_resultado.nil?)
            refute(mediana_resultado.nil?)
            refute(moda_resultado.nil?)
            refute(maximo_resultado.nil?)
            refute(minimo_resultado.nil?)
            refute(desviacion_resultado.nil?)
            
            if tipo == :disponibilidad
            assert_in_delta(1.611, media_resultado, 0.001)
            assert_equal(1.5, mediana_resultado)
            assert_equal(1.3333333333333333, minimo_resultado)
            assert_equal(2.0, maximo_resultado)
            
            elsif tipo == :costo_quirofano
            assert_equal(10000.0, media_resultado)
            assert_equal(10000.0, mediana_resultado)
            assert_equal([10000.0], moda_resultado)
            assert_equal(10000.0, minimo_resultado)
            assert_equal(10000.0, maximo_resultado)
            assert_equal(0.0, desviacion_resultado)
            
            elsif tipo == :costo_personal
            assert_in_delta(6388.888, media_resultado, 0.001)
            assert_equal(6666.666666666667, mediana_resultado)
            assert_equal(5000.0, minimo_resultado)
            assert_equal(7500.0, maximo_resultado)
            end
        end
    end
    
    def test_herencia
        assert(Sanitarios::Utilidades.is_a? Module)
        assert(Sanitarios::Utilidades.is_a? Object)
        assert(Sanitarios::Utilidades.is_a? BasicObject)
    end
end