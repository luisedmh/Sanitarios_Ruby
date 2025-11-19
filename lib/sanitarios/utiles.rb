module Sanitarios
    module Utiles
        def self.contar(array)
            contador = 0
            i = 0
            while array[i] != nil
                contador += 1
                i += 1
            end
            contador
        end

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
end