import estilos.*

class DocenteBasico {

    var property esGuardavida

    method estaHabilitadoPara(estudiante) = true

    method honorariosQueCorresponden(curso) = 20 + curso.recaudacionBruta() * self.porcentajeQueCorresponde() + self.extra(curso)

    method porcentajeQueCorresponde() = 0.1

    method extra(unCurso) = 0

}

class DocenteDedicado inherits DocenteBasico {

    var property estiloDedicado 

    override method estaHabilitadoPara(estudiante) = estudiante.dominaElEstilo(estiloDedicado)

    override method porcentajeQueCorresponde() = 0.15

}

class DocenteExterno inherits DocenteBasico {

    var property estudiantesMenores 
    var property cupoMaximoDeEstudiantesMenores 

    override method estaHabilitadoPara(estudiante) {
      return  if (estudiante.esMenor()){
            self.puedeInscribirseElEstudianteMenor() 
        } else {
            true 
        }
    }
    
    method puedeInscribirseElEstudianteMenor() = estudiantesMenores.size() <= cupoMaximoDeEstudiantesMenores

    override method extra(_curso) = _curso.estudiantes().size() * 3

}
