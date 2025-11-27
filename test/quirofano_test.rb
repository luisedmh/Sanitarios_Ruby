require "test_helper"
require "sanitarios/quirofano"

class QuirofanoTest < Test::Unit::TestCase
    def setup
        @equipo = ["Cirujano", "Anestesiologo", "Asistente"]
        @quirofano = Sanitarios::Quirofano.new(1, "Disponible", @equipo)
    end

    def test_inicializacion
        assert(@quirofano.instance_of?(Sanitarios::Quirofano))
        assert_equal(1, @quirofano.id)
        assert_equal("Disponible", @quirofano.estado)
        assert_equal(@equipo, @quirofano.equipo_medico)
    end

    def test_variable_de_clase_existe
        assert(Sanitarios::Quirofano.class_variables.include?(:@@cantidad_quirofanos))
    end

    def test_metodo_de_clase_existe
        assert_respond_to(Sanitarios::Quirofano, :total_quirofanos)
        assert_respond_to(Sanitarios::Quirofano, :reset_total_quirofanos)
    end

    def test_incremento_contador
        Sanitarios::Quirofano.reset_total_quirofanos
        q1 = Sanitarios::Quirofano.new(1, "Q1", @equipo)
        q2 = Sanitarios::Quirofano.new(2, "Q2", @equipo)

        assert_equal(2, Sanitarios::Quirofano.total_quirofanos)
    end

    def test_reset_contador
        Sanitarios::Quirofano.reset_total_quirofanos
        assert_equal(0, Sanitarios::Quirofano.total_quirofanos)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@quirofano, :id)
        assert_respond_to(@quirofano, :estado)
        assert_respond_to(@quirofano, :equipo_medico)
        assert_respond_to(@quirofano, :to_s)
        assert_respond_to(@quirofano, :==)
        assert_respond_to(@quirofano, :equipo_medico=)
        assert_respond_to(@quirofano, :agregar_equipo)
        assert_respond_to(@quirofano, :crear_equipo_medico)
    end
    
    def test_getters
        assert_equal(1, @quirofano.id)
        assert_equal("Disponible", @quirofano.estado)
        assert_equal(@equipo, @quirofano.equipo_medico)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@quirofano.is_a?(Sanitarios::Quirofano))
        assert(@quirofano.is_a?(Object))
        assert(@quirofano.is_a?(BasicObject))
        assert(@quirofano.is_a?(Comparable))
    end

    def test_to_s
        salida = @quirofano.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Disponible"))
        for miembro in @equipo
            assert(salida.include?(miembro))
        end
    end

    def test_manejo_errores
        assert_raise(TypeError) { Sanitarios::Quirofano.new("uno", "Libre", []) }
        assert_raise(TypeError) { Sanitarios::Quirofano.new(1, 123, []) }
        assert_raise(TypeError) { Sanitarios::Quirofano.new(1, "Libre", "no_array") }
        assert_raise(TypeError) { @quirofano.equipo_medico = "no es un array" }
        assert_raise(TypeError) { @quirofano.crear_equipo_medico("no es un array") }
        assert_raise(TypeError) { @quirofano.agregar_equipo(123) }
    end

    def test_igualdad_quirofano_mismo_valor
        q1 = Sanitarios::Quirofano.new(1, "Disponible", ["Cirujano"])
        q2 = Sanitarios::Quirofano.new(1, "Disponible", ["Cirujano"])
        assert(q1 == q2)
    end

    def test_igualdad_quirofano_diferente
        q1 = Sanitarios::Quirofano.new(3, "Disponible", ["B"])
        q2 = Sanitarios::Quirofano.new(3, "Disponible", ["A"])
        assert(!(q1 == q2))
    end

    def test_setter_equipo_medico
        quirofano = Sanitarios::Quirofano.new(1, "disponible", ["monitor", "anestesia"])
        
        nuevo_equipo = ["monitor", "asistente", "ecografo"]
        quirofano.equipo_medico = nuevo_equipo
        assert_equal(nuevo_equipo, quirofano.equipo_medico)
        
        otro_equipo = ["rayos x", "ecógrafo"]
        quirofano.crear_equipo_medico(otro_equipo)
        assert_equal(otro_equipo, quirofano.equipo_medico)
    end

    def test_agregar_equipo
        quirofano = Sanitarios::Quirofano.new(1, "disponible", ["monitor"])
        
        quirofano.agregar_equipo("cirujano")
        assert_equal(["monitor", "cirujano"], quirofano.equipo_medico)
    end

    def test_quirofano_comparable
        q1 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano", "Anestesiologo"])
        q2 = Sanitarios::Quirofano.new(2, "ocupado", ["Cirujano", "Anestesiologo", "Asistente", "Enfermero"])
        q3 = Sanitarios::Quirofano.new(3, "mantenimiento", ["Cirujano", "Anestesiologo", "Asistente"])
        
        assert(q1 < q2)
        assert(q2 > q3)
        assert(q3 > q1)
        
        q4 = Sanitarios::Quirofano.new(1, "disponible", ["Cirujano", "Anestesiologo"])
        assert(q1 == q4)
        assert(q1 <= q4)
        assert(q1 >= q4)
        
        assert(q1 <= q2)
        assert(q2 >= q1)
        assert(q3.between?(q1, q2))
    end
end