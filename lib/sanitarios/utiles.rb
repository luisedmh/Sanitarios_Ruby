module Sanitarios
    module Utiles
        def self.contar(array)
            contador = 0
            for _ in array
                contador += 1
            end
            contador
        end
    end
end