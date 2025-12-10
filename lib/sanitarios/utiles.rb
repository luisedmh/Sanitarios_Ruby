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
    end
end
