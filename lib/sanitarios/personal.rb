module Sanitarios
    class Personal
        @@total_personal = 0

        attr_reader :id, :nombre, :turno

        def initialize(id, nombre, turno)
            raise TypeError, "id debe ser un Integer" unless Integer === id
            raise TypeError, "nombre debe ser un String" unless String === nombre
            raise TypeError, "turno debe ser un String" unless String === turno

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

        def ==(other)
            @id == other.id && @estado == other.estado && @turno == other.turno
        end
    end
end
