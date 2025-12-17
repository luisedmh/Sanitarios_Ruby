require_relative 'servicio_quirurgico'
require_relative 'cirugia_mayor'
require_relative 'cirugia_menor'

module Sanitarios

    class DSLQuirurgico
        def initialize(id, &block)
            @id = id
            
            @tipo = nil
            @nombre_servicio = nil
            @precio = nil
            @equipamiento = {}
            @quirofanos = []
            @personal_global = []
            
            instance_eval(&block) if block_given?
        end
    end

end