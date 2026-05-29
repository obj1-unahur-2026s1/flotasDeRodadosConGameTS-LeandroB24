import rodados.*
import pedidos.*

class Dependencia{
    const flota = #{}
    const empleados
    const pedidos = #{}
    method flota() = flota
    method empleados() = empleados

    method agregarPedido(unPedido) {pedidos.add(unPedido)}
    method quitarPedido(unPedido) {pedidos.remove(unPedido)}
    method agregar(unRodado) {flota.add(unRodado)}
    method quitar(unRodado) {flota.remove(unRodado)}

    method pesoTotalFlota() = flota.sum({r => r.peso()})
    method estaBienEquipada() = flota.size() > 2 && self.todosVanMinimoA(100)
    method todosVanMinimoA(unaVelocidad) = flota.all({r=> r.velocidad() >= unaVelocidad})
    //Este metodo de capacidadTotalEnColor(color) es muy útil a futuro!
    method capacidadTotalEnColor(color) = self.flotaDeColor(color).sum({r=> r.capacidad()})
    method flotaDeColor(unColor) = flota.filter({r=> r.color() == unColor})  //Filtra la lista
    method colorDeRodadoMasRapido() = self.rodadoMasRapido().color()
    method rodadoMasRapido() = flota.max({r=> r.velocidad()})
    method capacidadFaltante() = 0.max( empleados - self.capacidadFlota() )
    method capacidadFlota() = flota.sum({r=> r.capacidad()})
    method esGrande() = empleados.size() >= 40 && flota.size() >= 5

    method totalPasajerosDePedidos() = pedidos.sum({p=> p.cantidadPasajeros()})
    method quePedidosNoPuedenSerSatisfechosPorNingunAuto(){
        return pedidos.filter({p=> !self.algunAutoSatisface(p)})
    }
    method algunAutoSatisface(unPedido) = flota.any({a=> unPedido.puedeSatisfacerlo(a)})

}