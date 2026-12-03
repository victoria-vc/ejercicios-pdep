import wollok.*


// Ejercicio 1

object mascota {

    var energia = 50
    var hambre = 20

    method energia() = energia

    method hambre() = hambre

    method comer(gramos) {
    hambre = (hambre - gramos / 2).max(0)
    energia += 10
}

    method puedeComer() = hambre >= 0
    method puedeJugar() = energia > 30

    method jugar(minutos){
        if(puedeJugar()){
            energia -= 2 * minutos 
            hambre += 15
        }
    }

    method dormir(){
        energia = 100
        hambre += 25
    }

    method estaContenta() = energia > 70 && hambre < 30

}

// Ejercicio 2

object cafetera {

    var agua = 1000
    var gramosCafe = 200

    method agua() = agua

    method gramosCafe() = gramosCafe

    method tieneInsumosParaUnCafe() = agua >= 200 && gramosCafe >= 15

    
    method prepararCafe(){
        if(!tieneInsumosParaUnCafe()){
            self.error("No hay insumos suficientes")
        }
        agua -= 200
        gramosCafe -= 15
    }

    method recargar() {
        agua = 1000
        gramosCafe = 200
    }

}

object barista {

    var cantidadCafes = 0
    var cafetera = cafetera

    method cantidadCafes() = cantidadCafes

    method cafetera() {
        cafetera = nuevaCafetera
    }

    method servirCafe() {
        if(!cafetera.tieneInsumosParaUnCafe()){
            cafetera.recargar()
        }
        cafetera.prepararCafe()
        cantidadCafes += 1
    }
}

// Ejercicio 3
na plataforma de streaming quiere calcular cuánto paga cada usuario por mes según el plan que tiene contratado. Todos los planes entienden el mensaje `costoMensual(usuario)`.

**Planes disponibles (objetos bien conocidos):**
- `planBasico`: tiene un costo fijo de `$3000`.
- `planFamiliar`: cuesta `$5000` base, más `$800` por cada perfil adicional que tenga el usuario (si tiene más de `1` perfil).
- `planEstudiante`: cuesta `$2500` si el usuario tiene menos de `25` años; de lo contrario, cuesta `$4000`.

**Se pide:**
1. Modelar los tres planes de forma polimórfica.
2. Modelar al menos dos usuarios (por ejemplo, `ana` y `lucas`) que conozcan su edad, su cantidad de perfiles y su plan actual, y respondan a:
   - `cuantoPaga()`: devuelve el costo mensual según su plan.
   - `cambiarPlan(nuevoPlan)`: actualiza el plan del usuario.

object planBasico {
    method costoMensual(usuario) = 3000
}

object planFamiliar {
    method costoMensual(usuario) {
        const perfilesAdicionales = (usuario.cantidadPerfiles() - 1).max(0)
        return 5000 + 800 * perfilesAdicionales
    }
}

object planEstudiante {
    method costoMensual(usuario) = if (usuario.edad() < 25) 2500 else 4000
}

class Usuario {
    var edad
    var cantidadPerfiles
    var plan

    method edad() = edad
    method cantidadPerfiles() = cantidadPerfiles
    method plan() = plan

    method cuantoPaga() = plan.costoMensual(self)

    method cambiarPlan(nuevoPlan) {
        plan = nuevoPlan
    }
}

const ana = new Usuario(edad = 22, cantidadPerfiles = 1, plan = planEstudiante)
const lucas = new Usuario(edad = 30, cantidadPerfiles = 4, plan = planFamiliar)

// Ejercicio 4

class Producto {
    const nombre
    const precioBase
    const esImportado

    method esImportado() = esImportado
    
    method nombre() = nombre

    method precioBase() = precioBase

    method precioFinal() = if (esImportado) precioBase * 1.2 else precioBase

    method esCaro() = self.precioFinal() > 10000
}

object carrito {
    const productos = []

    method agregar(producto) {
        productos.add(producto)
    }

    method quitar(producto) {
        productos.remove(producto)
    }

    method totalAPagar() = productos.sum({ producto => producto.precioFinal() })

    method productosCaros() = productos.filter({ producto => producto.esCaro() })

    method hayAlgunImportado() = productos.any({ producto => producto.esImportado() })

    method productoMasCaro() = productos.max({ producto => producto.precioFinal() })
}

// Ejercicio 6

object espada {
    method puntosDanio(guerrero, distancia) = 25
}

object arco {
    method puntosDanio(guerrero, distancia) = if (distancia > 10) 15 else 5
}

object bastonMagico {
    method puntosDanio(guerrero, distancia) = 10 * guerrero.inteligencia()
}

class Guerrero {

    var vida = 100
    var inteligencia
    var arma

    method vida() = vida
    method inteligencia() = inteligencia
    method arma() = arma

    method estaVivo() = vida > 0

    method poderDeAtaque(distancia) = arma.puntosDanio(self, distancia)

    method perderVida(cantidad) {
        vida = (vida - cantidad).max(0)
    }

    method atacar(otroGuerrero, distancia) {
        if (self.estaVivo()) { // acá verificamos que nosotros estamos vivos xdxd
            otroGuerrero.perderVida(self.poderDeAtaque(distancia))
        }
    }
}

object arena {

    const participantes = []

    method agregar(guerrero) {
        participantes.add(guerrero)
    }

    method quienesSiguenEnPie() = participantes.filter({ guerrero => guerrero.estaVivo() })

    method todosTienenPoderMayorA(valor, distancia) =
        self.quienesSiguenEnPie().forAll({ guerrero => guerrero.poderDeAtaque(distancia) > valor })
}