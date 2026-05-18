object knightRider{
    method peso(){
        return 500
    }

    method nivelDePeligrosidad(){
        return 10
    }
}

object bumblebee{
    var property esRobot = true
    method peso(){
        return 800
    }

    method nivelDePeligrosidad(){
        if(esRobot){
            return 30
        } else {
            return 15
        }
    }
}

object paqueteDeLadrillos{
   var cantidadDeLadrillos = 10

   method cambiarCantidad(nuevaCantidad){
    cantidadDeLadrillos = nuevaCantidad
   }

   method peso(){
    return cantidadDeLadrillos * 2
   }

   method nivelDePeligrosidad(){
    return 2
   }
}

object arenaAGranel{
    var pesoActual = 5
    method peso(){
        return pesoActual
    }
    
    method nivelDePeligrosidad(){
        return 1
    }

    method cambiarPeso(nuevoPeso){
        pesoActual = nuevoPeso
    }
}

object bateriaAntiaerea{
    var property cargadoConMisiles = true

    method peso(){
        if(cargadoConMisiles){
            return 300
        } else {
            return 200
        }
    }
    
    method nivelDePeligrosidad(){
        if(cargadoConMisiles){
            return 100
        } else {
            return 0
        }
    } 
}

object contenedorPortuario{
    const property cosasContenedor = []

     method agregar(unaCosa) {
        cosasContenedor.add(unaCosa)
    }

    method peso(){
        return 100 + cosasContenedor.sum({cc => cc.peso()})
    }

    method nivelDePeligrosidad(){
        if(cosasContenedor.isEmpty()){
            return 0
        }

        return cosasContenedor.map({ c => c.nivelPeligrosidad() }).max()

    }
}

object residuosRadioactivos{
    var pesoActual = 5
    method peso(){
        return pesoActual
    }
    
    method nivelDePeligrosidad(){
        return 200
    }

    method cambiarPeso(nuevoPeso){
        pesoActual = nuevoPeso
    }
}

object embalajeDeSeguridad{
    var cosaEmbalada = arenaAGranel

    method cambiarCosaEmbalada(nuevaCosa){
        cosaEmbalada = nuevaCosa
    }

    method peso(){
        return cosaEmbalada.peso()
    }

    method nivelDePeligrosidad(){
        return cosaEmbalada.nivelDePeligrosidad() / 2
    }
}
