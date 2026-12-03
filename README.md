# Ejercicios de Haskell
(Hasta el 14 son de la clase)
## Ejercicio 1: Tiempo de viaje

Una combi tarda 1.5 horas en recorrer 100 km.

Dada una distancia, obtener el tiempo del viaje.

---

## Ejercicio 2: Costo por tiempo

El costo de un viaje es:
- $5000 base
- $200 por minuto

Dada una cantidad de horas, obtener el costo de un viaje.

---

## Ejercicio 3: Costo por distancia

Teniendo en cuenta que:
- La combi tarda 1.5 horas cada 100 km
- El costo es $5000 base + $200 por minuto

Obtener el costo de un viaje dada una distancia.

---

## Ejercicio 4: Longitud de un string

Dado un String, obtener su longitud.

---

## Ejercicio 5: Número par

Dado un número, indicar si es par.

---

## Ejercicio 6: Número impar

Dado un número, indicar si es impar.

---

## Ejercicio 7: Aplicar función

Definir una función que:
- reciba una función
- reciba un valor

y aplique la función al valor.

---

## Ejercicio 8: Sumar dos

Definir una función que sume 2 a un número.

---

## Ejercicio 9: Palabra más corta

Dadas dos palabras, devolver la longitud de la palabra más corta.

---

## Ejercicio 10: Empieza con A

Dada una palabra, indicar si empieza con la letra 'A'.

---

## Ejercicio 11: Composición de funciones

Definir la función de composición:

(f . g)(x) = f(g(x))

---

## Ejercicio 12: Peso de un pino

En una plantación de pinos:

- Cada árbol tiene una altura en metros
- El peso se calcula así:
  - 3 kg por cada centímetro hasta 3 metros
  - 2 kg por cada centímetro por encima de 3 metros

Definir la función `pesoPino`, que recibe la altura y devuelve el peso.

---

## Ejercicio 13: Peso útil

Una fábrica de muebles acepta árboles que pesen entre:

- 400 kg y 1000 kg

Definir la función `esPesoUtil`, que indique si un peso es útil.

---

## Ejercicio 14: Pino útil

Definir la función `sirvePino`, que:
- recibe la altura de un pino
- indica si sirve para la fábrica

---

## Ejercicio "League of Haskell"
[Enunciado](./assets/Ejercicio-LeagueOfHaskell.pdf)

---

## Parcial Funcional "Tierra de Barbaros"
[Enunciado](./assets/Parcial-Funcional-Tierra-de-Barbaros.pdf)

---


## Parcial Funcional (tomado 01/06/26) "Héroes de Leyenda"
[Enunciado](./assets/Parcial-Funcional-Héroes-de-Leyenda.pdf)

---

# Ejercicios de Prolog

## Ejercicio 1: Progenitores y abuelos

Dada una base de conocimientos con `progenitor(Progenitor, Hijo)`, definir el predicado `abuelo/2` que relacione a un abuelo o abuela con su nieto o nieta.

---

## Ejercicio 2: Hermanos

Definir el predicado `hermano/2` que relacione a dos personas distintas que comparten al menos un progenitor.

---

## Ejercicio 3: Tíos

Definir el predicado `tio/2` que relacione a una persona con su sobrino o sobrina (es decir, es hermano o hermana de alguno de sus progenitores).

---

## Ejercicio 4: Tiempo de viaje

Sabiendo los tramos disponibles `tramo(Origen, Destino, DistanciaKm)` y que una combi tarda 1.5 horas en recorrer 100 km:

Definir el predicado inversible `tiempoViaje/3` que relacione un origen, un destino y el tiempo del viaje en horas.

---

## Ejercicio 5: Costo de viaje

El costo de un viaje es:
- $5000 base
- $200 por minuto

Definir el predicado inversible `costoViaje/3` que relacione un origen, un destino y el costo total del viaje.

---

## Ejercicio 6: Viaje económico

Definir el predicado inversible `viajeEconomico/2` que relacione un origen y un destino cuyo costo de viaje sea menor a $15000.

---

## Ejercicio 7: Materias sin aprobar

Dada una base de conocimientos con `estudiante/1`, `materia/1` y `aprobo(Estudiante, Materia, Nota)`:

Definir el predicado inversible `debeMateria/2` que relacione a un estudiante con las materias que todavía no aprobó.

---

## Ejercicio 8: Estudiante al día

Definir el predicado inversible `estaAlDia/1` que se cumpla para un estudiante si aprobó todas las materias existentes.

---

## Ejercicio 9: Promoción

Definir el predicado inversible `promocionoTodo/1` que se cumpla si un estudiante aprobó todas las materias y en todas obtuvo una nota mayor o igual a 8.

---

## Ejercicio 10: Peso de un pino

En una plantación de pinos representada mediante `pino(Id, AlturaMetros)`:
- El peso se calcula así:
  - 3 kg por cada centímetro hasta 3 metros
  - 2 kg por cada centímetro por encima de 3 metros

Definir el predicado inversible `pesoPino/2` que relacione cada pino con su peso.

---

## Ejercicio 11: Pino útil

Una fábrica de muebles acepta árboles que pesen entre:
- 400 kg y 1000 kg

Definir los predicados `esPesoUtil/1` y `sirvePino/1` (inversible) que indiquen si un peso es útil y si un pino sirve para la fábrica.

---

## Ejercicio 12: Peso total útil

Definir el predicado `pesoTotalUtil/1` que relacione el peso total resultante de sumar los pesos de todos los pinos que sirven para la fábrica.

---

## Parcial Lógico "Guerrero Ninja Argento"
[Enunciado](..assets/Parcial-Logico-Guerrero.pdf)

# Ejercicios de Wollok


## Ejercicio 1
Modelar una mascota virtual representada por un objeto bien conocido (`object mascota`) que conoce su nivel de energía (arranca en `50`) y su nivel de hambre (arranca en `20`).

**Comportamiento esperado:**
- `comer(gramos)`: reduce el hambre en la mitad de los gramos ingeridos (el hambre nunca puede ser menor a `0`) y aumenta la energía en `10`.
- `jugar(minutos)`: solo puede jugar si tiene más de `30` de energía. Al jugar, pierde `2` puntos de energía por cada minuto jugado y su hambre aumenta en `15`. Si no tiene suficiente energía, no hace nada.
- `dormir()`: restaura la energía a `100` y aumenta el hambre en `25`.
- `estaContenta()`: devuelve `true` si su energía es mayor a `70` y su hambre es menor a `30`.

---

## Ejercicio 2
Modelar un sistema simple de cafetería con los siguientes objetos bien conocidos:

- **`cafetera`**: conoce cuánta agua (en ml, arranca en `1000`) y cuántos gramos de café molido tiene (arranca en `200`).
  - `tieneInsumosParaUnCafe()`: es verdadero si tiene al menos `200` ml de agua y `15` g de café.
  - `prepararCafe()`: descuenta `200` ml de agua y `15` g de café. Si no alcanzan los insumos, debe lanzar un error (`self.error("No hay insumos suficientes")`).
  - `recargar()`: vuelve el agua a `1000` ml y el café a `200` g.
- **`barista`**: conoce a la `cafetera` con la que trabaja y lleva la cuenta de cuántos cafés sirvió (arranca en `0`).
  - `servirCafe()`: si la cafetera tiene insumos, le pide que prepare un café y suma `1` a su contador. Si no tiene insumos, primero recarga la cafetera y luego sirve el café.

---

## Ejercicio 3
Una plataforma de streaming quiere calcular cuánto paga cada usuario por mes según el plan que tiene contratado. Todos los planes entienden el mensaje `costoMensual(usuario)`.

**Planes disponibles (objetos bien conocidos):**
- `planBasico`: tiene un costo fijo de `$3000`.
- `planFamiliar`: cuesta `$5000` base, más `$800` por cada perfil adicional que tenga el usuario (si tiene más de `1` perfil).
- `planEstudiante`: cuesta `$2500` si el usuario tiene menos de `25` años; de lo contrario, cuesta `$4000`.

**Se pide:**
1. Modelar los tres planes de forma polimórfica.
2. Modelar al menos dos usuarios (por ejemplo, `ana` y `lucas`) que conozcan su edad, su cantidad de perfiles y su plan actual, y respondan a:
   - `cuantoPaga()`: devuelve el costo mensual según su plan.
   - `cambiarPlan(nuevoPlan)`: actualiza el plan del usuario.

---

## Ejercicio 4
Modelar una tienda online utilizando clases para los productos y un objeto para el carrito.

**Clase `Producto`:**
- Tiene `nombre`, `precioBase` y si `esImportado` (booleano).
- `precioFinal()`: si es importado, aplica un recargo del `20%` sobre el precio base; si es nacional, devuelve el precio base sin recargos.

**Objeto `carrito`:**
- Mantiene una colección de productos agregados (`const productos = []`).
- `agregar(producto)` y `quitar(producto)`: modifican los productos del carrito.
- `totalAPagar()`: devuelve la suma de los precios finales de todos los productos.
- `productosCaros()`: devuelve los productos cuyo precio final supera los `$10000`.
- `hayAlgunImportado()`: indica si al menos un producto del carrito es importado.
- `productoMasCaro()`: devuelve el producto con mayor precio final.

---

## Ejercicio 5
Modelar personajes que combaten en una arena usando distintas armas polimórficas.

**Armas (objetos bien conocidos):**
- `espada`: otorga `25` puntos de daño base.
- `arco`: otorga `15` puntos de daño si la distancia al objetivo es mayor a `10` metros, o `5` si es menor o igual a `10`.
- `bastonMagico`: otorga `10` puntos de daño por cada punto de inteligencia del portador.

**Clase `Guerrero`:**
- Conoce su `vida` (arranca en `100`), su `inteligencia`, su `arma` actual y si `estaVivo()` (`vida > 0`).
- `poderDeAtaque(distancia)`: devuelve el daño que aporta su arma a esa distancia.
- `atacar(otroGuerrero, distancia)`: si está vivo, le resta a `otroGuerrero` tanta vida como su propio poder de ataque (la vida nunca baja de `0`).

**Objeto `arena`:**
- Conoce una lista de `participantes` (`Guerrero`).
- `quienesSiguenEnPie()`: devuelve la lista de guerreros que están vivos.
- `todosTienenPoderMayorA(valor, distancia)`: indica si todos los participantes vivos superan ese poder de ataque.

## Parcial Objetos "Intensamente"
[Enunciado](./assets/Parcial-Objetos-Intensamente.pdf)