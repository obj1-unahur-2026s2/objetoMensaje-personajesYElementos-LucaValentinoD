object luisa{
    var personajeActivo = mario
    method aparece(unElemento){
        personajeActivo.encontrar(unElemento)
    }

    method cambiarJugador(){
        if(personajeActivo == mario){
            personajeActivo = floki
        } else{
            personajeActivo = mario
        }
        
    }
}

object floki {
    var arma = ballesta

    method encontrar(elemento) {
        if (arma.estaCargada()) {
            elemento.recibirAtaque(arma.potencia())
            arma.usar()
        }
    }

    method cambiarDeArma(nuevaArma) {
        arma = nuevaArma
    }
}

object mario{
    var recolectado = 0
    var ultimoElemento = aurora
    method encontrar(elemento){
        recolectado = recolectado + elemento.otorgarValor()
        ultimoElemento = elemento
    }

    method estaFeliz(){
        return (recolectado >= 50) || (ultimoElemento.altura >= 10)
    }
}

object ballesta{
    var flechas = 10
    
    method usar() {
        flechas = flechas - 1
    }

    method estaCargada(){
        return flechas > 0
    }

    method potencia(){
        return 4
    }
}

object jabalina{
    var usada = false
    
    method usar() {
        usada = true
    }

    method estaCargada() {
        return !usada
    }

    method potencia(){
        return 30
    }
}

object castillo{
    var defensa = 150
    method altura(){
        return 20 
    }

    method defensa(){
        return defensa
    }
    
    method recibirAtaque(arma){
        arma.usar()
        defensa = defensa - arma.potencia()
    }

    method otorgarValor(){
        return defensa / 5
    }

    method recibirTrabajo() {
        defensa = (defensa + 20).min(200)
    }
}

object aurora{
    var viva = true
    method altura(){
        return 1
    }
    

    method viva(){
        return viva
    }

    method recibirAtaque(potencia) {
        if (potencia >= 10) {
            viva = false
        }
    }

    method recibirTrabajo() {
        
    }

    method otorgarValor(){
        return 15
    }
}

object tipa{
    var altura = 8
    method altura(){
        return altura
    }

    method otorgarValor(){
        return altura * 2
    }

    method recibirTrabajo() {
        altura = altura + 1
    }
}