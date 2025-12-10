module Sanitarios
    # Módulo con métodos utilitarios
    module Utiles
        # Cuenta los elementos de un array
        #
        # @param array [Array] Array a contar
        # @return [Integer] Cantidad de elementos
        def self.contar(array)
            contador = 0
            i = 0
            while array[i] != nil
                contador += 1
                i += 1
            end
            contador
        end

        # Comprueba si un valor pertenece a un array
        #
        # @param valor [Object] Valor a buscar
        # @param array [Array] Array donde buscar
        # @return [Boolean] true si pertenece, false en caso contrario
        def self.pertenece(valor, array)
            i = 0
            while array[i] != nil
                if array[i] == valor
                    return true
                end
                i += 1
            end
            false
        end
    end

    module Utilidades
        def self.media(datos)
            return 0.0 if datos.empty?
            datos.sum / datos.length.to_f
        end

        def self.mediana(datos, &bloque)
            datos_filtrados = if bloque 
                                datos.select(&bloque)
                              else
                                datos
                              end
            
            return 0.0 if datos_filtrados.empty?
            
            datos_ordenados = datos_filtrados.sort
            longitud = datos_ordenados.length
            
            longitud.odd? ? 
                datos_ordenados[longitud / 2].to_f : 
                (datos_ordenados[longitud / 2 - 1] + datos_ordenados[longitud / 2]) / 2.0
        end

        def self.moda(datos)
            return [] if datos.empty?
            frecuencias = datos.tally
            frecuencia_maxima = frecuencias.values.max
            frecuencias.select { |_, frecuencia| frecuencia == frecuencia_maxima }.keys
        end

        def self.maximo(datos)
            return 0.0 if datos.empty?
            datos.max.to_f
        end

        def self.minimo(datos)
            return 0.0 if datos.empty?
            datos.min.to_f
        end

        def self.desviacion_estandar(datos)
            return 0.0 if datos.empty?
            varianza = calcular_varianza(datos)
            Math.sqrt(varianza)
        end
        
        def self.calcular_varianza(datos)
            media_valor = media(datos)
            diferencias_cuadrado = datos.map { |x| (x - media_valor) ** 2 }
            diferencias_cuadrado.sum / datos.length
        end


        def self.crear_calculadora_estadistica(tipo_estadistica)
            ->(datos) do
                case tipo_estadistica
                when :media
                    media(datos)
                when :mediana
                    mediana(datos)
                when :moda
                    moda(datos)
                when :maximo
                    maximo(datos)
                when :minimo
                    minimo(datos)
                when :desviacion_estandar
                    desviacion_estandar(datos)
                else
                    raise ArgumentError, "Estadística no válida"
                end
            end
        end
        def self.n_veces(valor)
            ->(multiplicador) { valor * multiplicador }
        end
    end
end
