# Simón Dice - Flutter Game

Un juego de memoria clásico estilo "Simón Dice" desarrollado con **Flutter** y **Dart**. El proyecto demuestra el uso de gestión de estados, lógica asíncrona, reproducción de audio y diseño adaptativo (Responsive Design).

## Capturas de Pantalla

<p align="center">
  <img src="assets/capturas/inicio.jpeg" width="30%" />
  <img src="assets/capturas/lose.jpeg" width="30%" />
  <img src="assets/capturas/horizontal.jpeg" width="30%" />
</p>

| Pantalla Principal | Game Over | Modo Horizontal |
|:---:|:---:|:---:|
| <img src="assets/capturas/inicio.jpeg" width="200"> | <img src="assets/capturas/lose.jpeg" width="200"> | <img src="assets/capturas/horizontal.jpeg" width="300"> |

## Descripción del Proyecto

El objetivo del juego es memorizar y repetir una secuencia de colores y sonidos que se genera aleatoriamente y aumenta de dificultad en cada ronda.

### Características Principales:
* **Lógica de Juego:** Algoritmo que genera secuencias aleatorias y valida la entrada del usuario en tiempo real.
* **Feedback Visual y Auditivo:** Los botones brillan y emiten sonidos (notas musicales) al ser activados por la CPU o el usuario.
* **Dificultad Progresiva:** La velocidad de la secuencia aumenta conforme sube la puntuación.
* **Diseño Adaptativo:** Uso de `OrientationBuilder` para reorganizar la interfaz en modo Vertical (Portrait) y Horizontal (Landscape).
* **Arquitectura Limpia:** Código organizado en carpetas (`models`, `screens`, `widgets`) para separar la lógica de la interfaz.

## Tecnologías Usadas

Este proyecto fue creado utilizando las siguientes herramientas y widgets:

### Lenguaje y Framework
* **Dart:** Lenguaje de programación.
* **Flutter:** Framework de UI.

### Dependencias (Paquetes)
* `audioplayers: ^6.0.0`: Para la reproducción de efectos de sonido.

### Widgets Clave
* **`StatefulWidget`**: Para el manejo del estado del juego (puntuación, secuencias, turnos).
* **`OrientationBuilder`**: Para detectar el giro del dispositivo.
* **`Stack` & `Positioned`**: Para crear el diseño circular del tablero y el marcador central.
* **`AnimatedContainer`**: Para los efectos de brillo suave en los botones.
* **`GestureDetector`**: Para capturar los toques del usuario en las "rebanadas" del círculo.
* **`Future.delayed`**: Para controlar los tiempos y pausas asíncronas de la secuencia.


