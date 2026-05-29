import rodados.*
import dependencias.*

class Pedido{
    const distancia
    var tiempoMaximo
    var cantidadPasajeros
    const coloresIncompatibles = #{}

    method cantidadPasajeros() = cantidadPasajeros
    method velocidadRequerida() = distancia.div(tiempoMaximo) //distancia/tiempoMaximo
    method puedeSatisfacerlo(unAuto){
        return
        unAuto.velocidad() >= self.velocidadRequerida() + 20
        && unAuto.capacidad() >= cantidadPasajeros
        && !coloresIncompatibles.contains(unAuto.color())
    }
    method agregarColoresIncompatibles(unColor) {coloresIncompatibles.add(unColor)}
    method cambiarCantidadPasajeros(nuevaCantidad) {cantidadPasajeros = nuevaCantidad}
    method cambiarTiempoMaximo(nuevoTiempo) {tiempoMaximo = nuevoTiempo}
}