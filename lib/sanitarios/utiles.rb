module Sanitarios
    module Utiles
        def self.contar(array)
            contador = 0
            for _ in array
                contador += 1
            end
            contador
        end

        def self.pertenece(valor, array)
            for elemento in array
                return true if elemento == valor
            end
            false
        end
    end
end