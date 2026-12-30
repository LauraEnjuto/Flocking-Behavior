# Flocking Behavior

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-ff4f9a?style=for-the-badge" alt="Español" /></a>
  <a href="README.en.md"><img src="https://img.shields.io/badge/English-252d3f?style=for-the-badge" alt="English" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Unity-6.0-8a66e0?style=flat-square&labelColor=141925&logo=unity&logoColor=white" alt="Unity 6.0" />
  <img src="https://img.shields.io/badge/C%23-.NET-1eb07a?style=flat-square&labelColor=141925&logo=dotnet&logoColor=white" alt="C#" />
  <img src="https://img.shields.io/badge/POO-boids-1fa8a2?style=flat-square&labelColor=141925" alt="POO" />
</p>

<p align="center">
  <a href="https://lauraenjuto.github.io/Flocking-Behavior/"><img src="https://img.shields.io/badge/Ver%20en%20directo-%E2%86%92-1fa8a2?style=for-the-badge&labelColor=ff4f9a" alt="Ver la demo en directo" height="36" /></a>
</p>

<p align="center">
  <a href="https://lauraenjuto.github.io/Flocking-Behavior/"><img src="Flocking-underwater.gif" alt="Animación del flocking" width="100%" /></a>
</p>

Este proyecto es una implementación sencilla y visual del *flocking behavior* (comportamiento de bandada), inspirada en el movimiento natural de pájaros, peces y otros animales que forman grupos cohesionados.

## 💡 Sobre el proyecto

Esta simulación muestra las tres reglas básicas del flocking que introdujo Craig Reynolds:

- **Separación** – Evitar amontonarse con los vecinos.
- **Alineación** – Girar hacia la dirección media de los vecinos.
- **Cohesión** – Moverse hacia la posición media de los vecinos.

Al combinar estas reglas, los agentes (también llamados *boids*) se mueven en grupo de forma compleja y realista.

## 🛠️ Tecnologías

- **Unity** – Para el desarrollo y la simulación en tiempo real.
- **C#** – Para programar el comportamiento de los boids (agentes).
- **Programación orientada a objetos (POO)** – Para estructurar la lógica de separación, alineación y cohesión.

## 🚀 Cómo probarlo

Para probar la simulación en tu ordenador:

1. Clona el repositorio:
   ```bash
   git clone https://github.com/LauraEnjuto/Flocking-Behavior.git
   ```
2. Abre el proyecto con **Unity 6** (6000.0.53f1).
3. Abre `Assets/Scenes/Flocking Scene.unity` y dale a **Play**.

Puedes ajustar el banco de peces en el objeto `Flock Fishes Spawner` y la cámara en el componente `CameraOrbit` de la Main Camera.
