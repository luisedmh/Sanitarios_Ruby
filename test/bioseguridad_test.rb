require "test_helper"
require "sanitarios/bioseguridad"


class BioseguridadTest < Test::Unit::TestCase
    def setup
        @equipo = ["Cirujano", "Anestesiologo"]
        @bioseguridad = Sanitarios::Bioseguridad.new(1, "Disponible", @equipo, "ISO 5", "Alta")
    end

    def test_inicializacion
        assert(@bioseguridad.instance_of?(Sanitarios::Bioseguridad))
        assert_equal(1, @bioseguridad.id)
        assert_equal("Disponible", @bioseguridad.estado)
        assert_equal(@equipo, @bioseguridad.equipo_medico)
        assert_equal("ISO 5", @bioseguridad.nivel_iso)
        assert_equal("Alta", @bioseguridad.complejidad_cirugia)
    end
    
    def test_metodos_existentes_instancia
        assert_respond_to(@bioseguridad, :id)
        assert_respond_to(@bioseguridad, :estado)
        assert_respond_to(@bioseguridad, :equipo_medico)
        assert_respond_to(@bioseguridad, :nivel_iso)
        assert_respond_to(@bioseguridad, :complejidad_cirugia)
        assert_respond_to(@bioseguridad, :to_s)
    end

    def test_getters
        assert_equal(1, @bioseguridad.id)
        assert_equal("Disponible", @bioseguridad.estado)
        assert_equal(@equipo, @bioseguridad.equipo_medico)
        assert_equal("ISO 5", @bioseguridad.nivel_iso)
        assert_equal("Alta", @bioseguridad.complejidad_cirugia)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@bioseguridad.is_a?(Sanitarios::Bioseguridad))
        assert(@bioseguridad.is_a?(Sanitarios::Quirofano))
        assert(@bioseguridad.is_a?(Object))
        assert(@bioseguridad.is_a?(BasicObject))
        assert(@bioseguridad.is_a?(Comparable))
    end

    def test_to_s
        salida = @bioseguridad.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Disponible"))
        for miembro in @equipo
            assert(salida.include?(miembro))
        end
        assert(salida.include?("ISO 5"))
        assert(salida.include?("Alta"))
    end

    def test_manejo_errores
        assert_raise(TypeError) { Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], 123, "Alta") }
        assert_raise(TypeError) { Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 6", 456) }
    end

    def test_igualdad_diferentes_objetos_mismos_datos
        b = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")
        f = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano"], "Clase A", "Local")
        assert(b == f)
    end

    def test_igualdad_diferentes_objetos_diferentes_datos
        b = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")
        f = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
        assert(!(b == f))
    end

    def test_igualdad_mismos_objetos_mismos_datos
        b1 = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")
        b2 = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")
        assert(b1 == b2)
    end

    def test_igualdad_mismos_objetos_diferentes_datos
        b1 = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")
        b2 = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Baja")
        assert(!(b1 == b2))
    end

    def test_setter_equipo_medico
        b = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")        
        nuevo_equipo = ["Asistente", "Estudiante"]
        b.equipo_medico = nuevo_equipo
        assert_equal(nuevo_equipo, b.equipo_medico)
        
        otro_equipo = ["rayos x", "ecógrafo"]
        b.crear_equipo_medico(otro_equipo)
        assert_equal(otro_equipo, b.equipo_medico)
    end

    def test_agregar_equipo
        b = Sanitarios::Bioseguridad.new(2, "Ocupado", ["Cirujano"], "ISO 5", "Alta")   
        
        b.agregar_equipo("Asistente")
        assert_equal(["Cirujano", "Asistente"], b.equipo_medico)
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

    def test_bioseguridad_comparable
        b1 = Sanitarios::Bioseguridad.new(1, "disponible", ["Cirujano", "Anestesiologo"], "ISO 5", "Alta")
        b2 = Sanitarios::Bioseguridad.new(2, "ocupado", ["Cirujano", "Anestesiologo", "Asistente", "Enfermero"], "ISO 7", "Media")
        b3 = Sanitarios::Bioseguridad.new(3, "mantenimiento", ["Cirujano", "Anestesiologo", "Asistente"], "ISO 5", "Alta")
        
        assert(b1 < b2)
        assert(b2 > b3)
        assert(b3 > b1)
        
        b4 = Sanitarios::Bioseguridad.new(1, "disponible", ["Cirujano", "Anestesiologo"], "ISO 5", "Alta")
        assert(b1 == b4)
        assert(b1 <= b4)
        assert(b1 >= b4)
        
        assert(b1 <= b2)
        assert(b2 >= b1)
        assert(b3.between?(b1, b2))
    end
end

