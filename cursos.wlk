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

}

class CursoBase inherits Curso {

   override method cumpleConLosObjetivosElEstudiante(estudiante) = estudiante.dominaAlmenosUnEstilo() || docente.esGuardavida()

}

class CursoEscuelitaNiños inherits CursoBase {
    
    override method cumpleConLosObjetivosElEstudiante(estudiante) = super(estudiante) && estudiante.edad() < 13

}

class CursoTerapeutico inherits Curso {

    override method cumpleConLosObjetivosElEstudiante(estudiante) = estudiante.dominaAlmenosUnEstiloRelajante()

}

//   > <