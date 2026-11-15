import estilos.*

class Docente {

    var property esGuardavida

    method estaHabilitadoPara(estudiante) 

}

class DocenteDedicado inherits Docente {

    var property estiloDedicado 

    override method estaHabilitadoPara(estudiante) = estudiante.dominaElestilo(estiloDedicado)

}

class DocenteExterno inherits Docente {

    var property estudiantesMenores
    var property cupoMaximoDeEstudiantesMenores 

    override method estaHabilitadoPara(estudiante) {
        if (estudiante.esMenor()){
            self.puedeInscribirseElEstudianteMenor() 
        } else {
            true 
        }
    }
    
    method puedeInscribirseElEstudianteMenor() = estudiantesMenores.size() < cupoMaximoDeEstudiantesMenores
}

class DocenteBasico inherits Docente {

    override method estaHabilitadoPara(estudiante) = true

}