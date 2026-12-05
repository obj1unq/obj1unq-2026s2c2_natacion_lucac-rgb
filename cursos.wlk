import estudiantes.*
import docentes.*

class Curso {

    const property estudiantes 
    var property docente
    var cupo 

    method cupo(_cupo){cupo = _cupo}

    method cupo() = cupo

    method estaIncriptoElEstudiante(estudiante) = estudiantes.contains(estudiante)

    method hayVacantesDisponibles() = estudiantes.size() < self.cupo()

    method elDocenteACargoEstaHabilitadoPara(estudiante) = docente.estaHabilitadoPara(estudiante)

    method cumpleConLosObjetivosElEstudiante(estudiante) 

    method inscribirEstudiante(estudiante){estudiantes.add(estudiante)}

    method recaudarFondos() = self.recaudacionBruta() - self.honorariosPorDocente()

    method recaudacionBruta() 

    method honorariosPorDocente()

    method algunoDomina(unEstilo) = estudiantes.any({e => e.dominaElEstilo(unEstilo)})

    method esInfantil() = estudiantes.all({e => e.esMenor()})

}

class CursoBase inherits Curso {

   override method cumpleConLosObjetivosElEstudiante(estudiante) = estudiante.dominaAlmenosUnEstilo() || docente.esGuardavida()

   override method recaudacionBruta() = (20 * estudiantes.size()) - self.descuentoPorEstudiante() 

   method descuentoPorEstudiante() = estudiantes.sum({e => e.descuentoQueCorresponde()})
   
   override method honorariosPorDocente() = docente.honorariosQueCorresponden(self)

}

class CursoEscuelitaNiños inherits CursoBase {
    
    override method cumpleConLosObjetivosElEstudiante(estudiante) = super(estudiante) && estudiante.edad() < 13

    override method recaudacionBruta() = super() + 500

}

class CursoTerapeutico inherits Curso {

    var property montoConfigurable

    override method cumpleConLosObjetivosElEstudiante(estudiante) = estudiante.dominaAlmenosUnEstiloRelajante()

    override method recaudacionBruta() = montoConfigurable 

    override method honorariosPorDocente() = docente.honorariosQueCorresponden(self)
}

//   > <