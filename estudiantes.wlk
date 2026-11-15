import estilos.*
import cursos.*


class Estudiante {

    const property estilosQueDomina = #{}
    var property edad 

    method inscribirEstudianteEn(curso){

        self.validarInscripcionA(curso)
        curso.inscribirEstudiante()

    }

    method validarInscripcionA(unCurso){
        self.validarEstudianteNoEstaTodaviaEn(unCurso)
        self.validarElCursoTieneVacantes(unCurso)
        self.validarElDocenteEstaHabilitado(unCurso)
        self.validarObjetivosDelCurso(unCurso)
    }

    method validarEstudianteNoEstaTodaviaEn(_curso){
        if (_curso.estaIncriptoEEstudiante(self)) {
            self.error("El estudiante ya esta inscripto")
        }
    }

    method validarElCursoTieneVacantes(_curso){
        if(! _curso.hayVacantesDisponibles()){
            self.error("El curso no tiene vacantes")
        }
    }

    method validarElDocenteEstaHabilitado(_curso){
        if(! _curso.elDocenteACargoEstaHabilitadoPara(self)){
            self.error("El docente a cargo del curso no esta habilitado")
        }
    }

    method validarObjetivosDelCurso(_curso){
        if(! _curso.cumpleConLosObjetivosElEstudiante(self)){
            self.error("El estudiante no cumple con los objetivos del curso")
        }
    }

    method dominaAlMenosUnEstiloRelajante() = self.dominaElEstilo(pecho) || self.dominaElEstilo(espalda)

    method dominaElEstilo(estilo) = estilosQueDomina.contains(estilo)

    method esMenor() = edad < 13

}