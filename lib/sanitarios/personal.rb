module Sanitarios
    class Personal
        attr_reader :id, :nombre, :turno

        def initialize(id, nombre, turno)
            raise TypeError, "id debe ser un Integer" unless id.is_a?(Integer)
            raise TypeError, "nombre debe ser un String" unless nombre.is_a?(String)
            raise TypeError, "turno debe ser un String" unless turno.is_a?(String)

            @id = id
            @nombre = nombre
            @turno = turno
        end

        def to_s
            salida = "ID: #{@id}\n"
            salida += "Nombre: #{@nombre}\n"
            salida += "Turno: #{@turno}\n"
            salida
        end
    end
end
