import cosas.*

object camion {
    const cosas = []

    method cargar(unaCosa){
        cosas.add(unaCosa)
    }

    method descargar(unaCosa){
        cosas.remove(unaCosa)   
    }

    method pesoTotal(){
       return 1000 + cosas.sum({c => c.peso()}) 
    }

    method pesosSonPares(){
        return cosas.all({c => c.peso() % 2 == 0 })
    }

    method algunoPesa(peso){
        return cosas.any({c=> c.peso() == peso})
    }

    method primerCosaConPeligrosidad(nivel){
        return cosas.findOrDefault({c => c.nivelDePeligrosidad() == nivel})
    }

    method superanNivelPeligrosidad(cosaDada){
        return cosas.filter({c => c.nivelDePeligrosidad() > cosaDada.nivelPeligrosidad()})
    }

    method pesoEstaExcedido(){
        return self.pesoTotal() > 2500
    }

    method puedeCircularEnRuta(nivel){
        return not self.pesoEstaExcedido() && cosas.all({c => c.nivelDePeligrosidad() < nivel})
    }


    method algunoPesaEntre(peso1, peso2){
        return cosas.any({c => c.peso().between(peso1, peso2)})
    }

    method cosaMasPesada(){
        return cosas.max({c=> c.peso()})
    }

}