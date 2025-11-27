require "test_helper"
require "sanitarios/personal"

class PersonalTest < Test::Unit::TestCase
    def setup
        @personal = Sanitarios::Personal.new(1, "Juan Pérez", "Mañana")
    end

    def test_inicializacion
        assert(@personal.instance_of?(Sanitarios::Personal))
        assert_equal(1, @personal.id)
        assert_equal("Juan Pérez", @personal.nombre)
        assert_equal("Mañana", @personal.turno)
    end

    def test_variable_de_clase_existe
        assert(Sanitarios::Personal.class_variables.include?(:@@total_personal))
    end

    def test_metodo_de_clase_existe
        assert_respond_to(Sanitarios::Personal, :total_personal)
        assert_respond_to(Sanitarios::Personal, :reset_total_personal)
    end

    def test_incremento_contador
        Sanitarios::Personal.reset_total_personal

        c = Sanitarios::Cirujano.new(1, "Pepe", "Mañana", "General")
        a = Sanitarios::Anestesiologo.new(2, "Ana", "Tarde", "administracion")

        assert_equal(2, Sanitarios::Personal.total_personal)
    end

    def test_reset_contador
        Sanitarios::Personal.reset_total_personal
        assert_equal(0, Sanitarios::Personal.total_personal)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@personal, :id)
        assert_respond_to(@personal, :nombre)
        assert_respond_to(@personal, :turno)
        assert_respond_to(@personal, :to_s)
        assert_respond_to(@personal, :==)
    end
    
    def test_getters
        assert_equal(1, @personal.id)
        assert_equal("Juan Pérez", @personal.nombre)
        assert_equal("Mañana", @personal.turno)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@personal.is_a?(Sanitarios::Personal))
        assert(@personal.is_a?(Object))
        assert(@personal.is_a?(BasicObject))
        assert(@personal.is_a?(Comparable))
    end

    def test_to_s
        salida = @personal.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Juan Pérez"))
        assert(salida.include?("Mañana"))
    end

    def test_manejo_errores
        assert_raise(TypeError) { Sanitarios::Personal.new("uno", "Ana", "Tarde") }
        assert_raise(TypeError) { Sanitarios::Personal.new(2, 123, "Tarde") }
        assert_raise(TypeError) { Sanitarios::Personal.new(3, "Ana", 456) }
    end

    def test_igualdad_personal_mismo_valor
        p1 = Sanitarios::Personal.new(1, "Ana", "Mañana")
        p2 = Sanitarios::Personal.new(1, "Ana", "Mañana")
        assert(p1 == p2)
    end

    def test_personal_diferente
        p1 = Sanitarios::Personal.new(1, "Ana", "Mañana")
        p2 = Sanitarios::Personal.new(1, "Ana", "Tarde")
        assert(!(p1 == p2))
    end

    def test_personal_comparable
        p1 = Sanitarios::Personal.new(1, "Juan Pérez", "Mañana")
        p2 = Sanitarios::Personal.new(2, "Ana García", "Tarde")
        p3 = Sanitarios::Personal.new(3, "Luis López", "Noche")
        
        assert(p1 < p2)
        assert(p2 > p1)
        assert(p3 > p2)
        
        p4 = Sanitarios::Personal.new(1, "Juan Pérez", "Mañana")
        assert(p1 == p4)
        assert(p1 <= p4)
        assert(p1 >= p4)
        
        assert(p1 <= p2)
        assert(p2 >= p1)
        assert(p2.between?(p1, p3))
    end

    def test_comparacion_entre_tipos
        personal = Sanitarios::Personal.new(1, "Juan", "Mañana")
        cirujano = Sanitarios::Cirujano.new(2, "Dr. García", "Mañana", "General")
        anestesiologo = Sanitarios::Anestesiologo.new(3, "Dr. López", "Tarde", "administracion")
        
        assert(personal < cirujano)
        assert(cirujano > personal)
        assert(anestesiologo > cirujano)
    end
end