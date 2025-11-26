module Sanitarios
    class CirugiaMayor < ServicioQuirurgico
        def initialize(id, nombre, quirofanos = [], personal = [])
            super(id, nombre, quirofanos, personal)
        end
    end
end