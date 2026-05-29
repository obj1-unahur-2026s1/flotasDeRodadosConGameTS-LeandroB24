import InteriorYMotorTrafic.*

class Corsa{
  var color
  //Al ser un molde, no es necesario poner "="
  method color() = color
  method pintarDe(unColor) {color = unColor}
  method capacidad() = 4
  method velocidad() = 150
  method peso() = 1300
  //Terminal:  var unCorsaRojo = new Corsa(color = "rojo")
}

class Kwid{
  var tieneTanqueAdicional
  method color() = "azul"
  method capacidad() = if(tieneTanqueAdicional) 3 else 4
  method velocidad() = if(tieneTanqueAdicional) 110 else 120
  method peso() = 1200 + if(tieneTanqueAdicional)150 else 0

  method agregarTanqueAdicional() {tieneTanqueAdicional = true}
  method quitarTanqueAdicional() {tieneTanqueAdicional = false}
  //Terminal: const kwidConTanque = new Kwid(tieneTanqueAdicional = true)
}

object trafic{
  var interior = comodo
  var motor = bataton
  method color() = "blanco"
  method capacidad() = interior.capacidad()
  method velocidad() = motor.velocidad()
  method peso() = 4000 + interior.peso() + motor.peso()

  method cambiarInterior(nuevoInterior) {interior = nuevoInterior}
  method cambiarMotor(nuevoMotor) { motor = nuevoMotor}
}

class AutoEspecial{
  var color
  const capacidad
  const velocidad
  const peso

  method color() = color
  method capacidad() = capacidad
  method velocidad() = velocidad
  method peso() = peso
  method pintarDe(unColor) {color = unColor}
}