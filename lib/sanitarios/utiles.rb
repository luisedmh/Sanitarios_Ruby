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

        # Calcula la media aritmética de una lista de valores numéricos.
        #
        # @param datos [Array<Numeric>] Lista de valores.
        # @return [Float] La media de los datos o 0.0 si está vacío.
        def self.media(datos)
            return 0.0 if datos.empty?
            datos.sum / datos.length.to_f
        end

        # Calcula la mediana de un conjunto de datos.
        #
        # Si se proporciona un bloque, solo se tomarán en cuenta los elementos
        # que cumplan la condición del bloque.
        #
        # @param datos [Array<Numeric>] Lista de valores.
        # @yield [elemento] (opcional) Filtro para seleccionar datos.
        # @yieldparam elemento [Numeric] Cada elemento evaluado.
        # @yieldreturn [Boolean] true si el elemento se debe considerar.
        # @return [Float] La mediana o 0.0 si no hay datos tras filtrar.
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

        # Calcula la moda (los valores más frecuentes) de un conjunto de datos.
        #
        # @param datos [Array<Numeric>] Lista de valores.
        # @return [Array<Numeric>] Lista con los valores más frecuentes.
        #   Si no hay datos, devuelve un array vacío.
        def self.moda(datos)
            return [] if datos.empty?
            frecuencias = datos.tally
            frecuencia_maxima = frecuencias.values.max
            frecuencias.select { |_, frecuencia| frecuencia == frecuencia_maxima }.keys
        end

        # Devuelve el valor máximo de la lista.
        #
        # @param datos [Array<Numeric>] Lista de valores.
        # @return [Float] Máximo valor numérico o 0.0 si está vacío.
        def self.maximo(datos)
            return 0.0 if datos.empty?
            datos.max.to_f
        end

        # Devuelve el valor mínimo de la lista.
        #
        # @param datos [Array<Numeric>] Lista de valores.
        # @return [Float] Mínimo valor numérico o 0.0 si está vacío.
        def self.minimo(datos)
            return 0.0 if datos.empty?
            datos.min.to_f
        end

        # Calcula la desviación estándar de los datos.
        #
        # @param datos [Array<Numeric>] Lista de valores.
        # @return [Float] Desviación estándar o 0.0 si está vacío.
        def self.desviacion_estandar(datos)
            return 0.0 if datos.empty?
            varianza = calcular_varianza(datos)
            Math.sqrt(varianza)
        end

        # Calcula la varianza de un conjunto de datos.
        #
        # @param datos [Array<Numeric>] Lista de valores.
        # @return [Float] Varianza de los datos.
        def self.calcular_varianza(datos)
            media_valor = media(datos)
            diferencias_cuadrado = datos.map { |x| (x - media_valor) ** 2 }
            diferencias_cuadrado.sum / datos.length
        end

        # Crea una lambda que calcula un tipo de estadística dada sobre un array.
        #
        # @param tipo_estadistica [Symbol] Tipo de estadística a calcular.
        #   Puede ser :media, :mediana, :moda, :maximo, :minimo o :desviacion_estandar.
        # @return [Proc] Procedimiento que recibe un array y devuelve el cálculo solicitado.
        # @raise [ArgumentError] Si el tipo de estadística no es válido.
        #
        # @example Crear una calculadora de medias
        #   calc = Utilidades.crear_calculadora_estadistica(:media)
        #   calc.call([1,2,3]) # => 2.0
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

        # Crea una lambda que multiplica un valor un número n de veces.
        #
        # @param valor [Numeric] Valor base.
        # @return [Proc] Procedimiento que recibe un multiplicador y devuelve valor * multiplicador.
        #
        # @example
        #   duplicar = Utilidades.n_veces(2)
        #   duplicar.call(5) # => 10
        def self.n_veces(valor)
            ->(multiplicador) { valor * multiplicador }
        end
    end

end
