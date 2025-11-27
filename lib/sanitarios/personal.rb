module Sanitarios
    # Clase base para representar al personal del hospital
    #
    # @attr_reader [Integer] id Identificador del personal
    # @attr_reader [String] nombre Nombre del personal
    # @attr_reader [String] turno Turno asignado
    class Personal
        include Comparable
        @@total_personal = 0

        attr_reader :id, :nombre, :turno

        # Inicializa un miembro del personal
        #
        # @param id [Integer] Identificador
        # @param nombre [String] Nombre completo
        # @param turno [String] Turno
        # @raise [TypeError] si algún parámetro no es del tipo esperado
        def initialize(id, nombre, turno)
            raise TypeError, "id debe ser un Integer" unless Integer === id
            raise TypeError, "nombre debe ser un String" unless String === nombre
            raise TypeError, "turno debe ser un String" unless String === turno

            @id = id
            @nombre = nombre
            @turno = turno

            @@total_personal += 1
        end

        # Devuelve la representación en cadena
        #
        # @return [String] Información del personal
        def to_s
            salida = "ID: #{@id}\n"
            salida += "Nombre: #{@nombre}\n"
            salida += "Turno: #{@turno}\n"
            salida
        end

        # Total de personal instanciado
        #
        # @return [Integer]
        def self.total_personal
            @@total_personal
        end

        # Resetea el contador de personal
        def self.reset_total_personal
            @@total_personal = 0
        end

        # Compara igualdad con otro objeto
        #
        # @param other [Object] Otro objeto a comparar
        # @return [Boolean] true si son iguales, false en caso contrario
        def ==(other)
            return false unless other != nil
            @id == other.id && @nombre == other.nombre && @turno == other.turno
        end

        # ... (el resto del código se mantiene igual)

        # Compara este personal con otro para ordenamiento
        #
        # @param other [Personal] Otro personal a comparar
        # @return [Integer, nil] -1, 0, 1 o nil si no es comparable
        # @see Comparable
        def <=>(other)
            return nil unless other.is_a?(Personal)
            @id <=> other.id
        end
    end
end
