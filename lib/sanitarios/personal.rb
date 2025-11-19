module Sanitarios
    class Personal
        @@total_personal = 0

        attr_reader :id, :nombre, :turno

        def initialize(id, nombre, turno)
            raise TypeError, "id debe ser un Integer" unless id.is_a?(Integer)
            raise TypeError, "nombre debe ser un String" unless nombre.is_a?(String)
            raise TypeError, "turno debe ser un String" unless turno.is_a?(String)

            @id = id
            @nombre = nombre
            @turno = turno

            @@total_personal += 1
        end

        def to_s
            salida = "ID: #{@id}\n"
            salida += "Nombre: #{@nombre}\n"
            salida += "Turno: #{@turno}\n"
            salida
        end

        def self.total_personal
            @@total_personal
        end

        def self.reset_total_personal
            @@total_personal = 0
        end
    end
end
