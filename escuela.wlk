class Escuela {

    var property caja 
    const property cursos 

    method recaudar(){
        caja += self.recaudacionMensual()
    }

    method recaudacionMensual() = cursos.sum({c => c.recaudarFondos()})

    method cursoConEstilo(estilo) = self.cursosQueTienenEstilo(estilo).anyOne()
    
    method cursosQueTienenEstilo(unEstilo) = cursos.filter{c => c.algunoDomina(unEstilo)}

    method cursosInfantiles() = cursos.filter({c => c.esInfantil()})

    method docentesInfantiles() = (self.cursosInfantiles().map({c => c.docente()})).asSet()

}

//   > <