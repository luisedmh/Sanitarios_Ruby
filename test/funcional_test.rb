require "test_helper"
require "sanitarios/funcional"


class FuncionalTest < Test::Unit::TestCase
    def setup
        @equipo = ["Cirujano", "Anestesiologo"]
        @funcional = Sanitarios::Funcional.new(1, "Disponible", @equipo, "Clase A", "Local")
    end

    def test_inicializacion
        assert(@funcional.instance_of?(Sanitarios::Funcional))
        assert_equal(1, @funcional.id)
        assert_equal("Disponible", @funcional.estado)
        assert_equal(@equipo, @funcional.equipo_medico)
        assert_equal("Clase A", @funcional.tipo_invasion)
        assert_equal("Local", @funcional.tipo_anestesia)
    end

    def test_metodos_existentes_instancia
        assert_respond_to(@funcional, :id)
        assert_respond_to(@funcional, :estado)
        assert_respond_to(@funcional, :equipo_medico)
        assert_respond_to(@funcional, :tipo_invasion)
        assert_respond_to(@funcional, :tipo_anestesia)
        assert_respond_to(@funcional, :to_s)
    end

    def test_getters
        assert_equal(1, @funcional.id)
        assert_equal("Disponible", @funcional.estado)
        assert_equal(@equipo, @funcional.equipo_medico)
        assert_equal("Clase A", @funcional.tipo_invasion)
        assert_equal("Local", @funcional.tipo_anestesia)
    end

    def test_modulo
        assert(Module === Sanitarios)
    end

    def test_herencia
        assert(@funcional.is_a?(Sanitarios::Funcional))
        assert(@funcional.is_a?(Sanitarios::Quirofano))
        assert(@funcional.is_a?(Object))
        assert(@funcional.is_a?(BasicObject))
        assert(@funcional.is_a?(Comparable))
    end

    def test_to_s
        salida = @funcional.to_s
        assert(salida.include?("1"))
        assert(salida.include?("Disponible"))
        for miembro in @equipo
            assert(salida.include?(miembro))
        end
        assert(salida.include?("Clase A"))
        assert(salida.include?("Local"))
    end
    
    def test_manejo_errores
        assert_raise(TypeError) { Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano"], 123, "Local") }
        assert_raise(TypeError) { Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano"], "Clase B", 456) }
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
        f1 = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
        f2 = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
        assert(f1 == f2)
    end

    def test_igualdad_mismos_objetos_diferentes_datos
        f1 = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
        f2 = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano", "Anestesiologo"], "Clase A", "Total")
        assert(!(f1 == f2))
    end

    def test_setter_equipo_medico
        f = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano"], "Clase A", "Local")        
        nuevo_equipo = ["Asistente", "Estudiante"]
        f.equipo_medico = nuevo_equipo
        assert_equal(nuevo_equipo, f.equipo_medico)
        
        otro_equipo = ["rayos x", "ecógrafo"]
        f.crear_equipo_medico(otro_equipo)
        assert_equal(otro_equipo, f.equipo_medico)
    end

    def test_agregar_equipo
        f = Sanitarios::Funcional.new(2, "Ocupado", ["Cirujano"], "Clase A", "Local")   
        
        f.agregar_equipo("Asistente")
        assert_equal(["Cirujano", "Asistente"], f.equipo_medico)
    end

    def test_funcional_comparable
        f1 = Sanitarios::Funcional.new(1, "disponible", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
        f2 = Sanitarios::Funcional.new(2, "ocupado", ["Cirujano", "Anestesiologo", "Asistente", "Enfermero"], "Clase B", "General")
        f3 = Sanitarios::Funcional.new(3, "mantenimiento", ["Cirujano", "Anestesiologo", "Asistente"], "Clase A", "Regional")
        
        assert(f1 < f2)
        assert(f2 > f3)
        assert(f3 > f1)
        
        f4 = Sanitarios::Funcional.new(1, "disponible", ["Cirujano", "Anestesiologo"], "Clase A", "Local")
        assert(f1 == f4)
        assert(f1 <= f4)
        assert(f1 >= f4)
        
        assert(f1 <= f2)
        assert(f2 >= f1)
        assert(f3.between?(f1, f2))
    end
end

