# Flocking Behavior

<p align="center">
  <a href="README.md"><img src="https://img.shields.io/badge/Espa%C3%B1ol-252d3f?style=for-the-badge" alt="Español" /></a>
  <a href="README.en.md"><img src="https://img.shields.io/badge/English-ff4f9a?style=for-the-badge" alt="English" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Unity-6.0-8a66e0?style=flat-square&labelColor=141925&logo=unity&logoColor=white" alt="Unity 6.0" />
  <img src="https://img.shields.io/badge/C%23-.NET-1eb07a?style=flat-square&labelColor=141925&logo=dotnet&logoColor=white" alt="C#" />
  <img src="https://img.shields.io/badge/OOP-boids-1fa8a2?style=flat-square&labelColor=141925" alt="OOP" />
</p>

<p align="center">
  <a href="https://lauraenjuto.github.io/Flocking-Behavior/"><img src="https://img.shields.io/badge/Live%20demo-%E2%86%92-1fa8a2?style=for-the-badge&labelColor=ff4f9a" alt="Open the live demo" height="36" /></a>
</p>

<p align="center">
  <a href="https://lauraenjuto.github.io/Flocking-Behavior/"><img src="Flocking-underwater.gif" alt="Flocking Animation" width="100%" /></a>
</p>

This project is a simple and visual implementation of *flocking behavior*, inspired by the natural movement of birds, fish, or other animals that form cohesive groups.

## 💡 About the Project

This simulation demonstrates the three basic rules of flocking behavior introduced by Craig Reynolds:

- **Separation** – Avoid crowding neighbors.
- **Alignment** – Steer towards the average heading of neighbors.
- **Cohesion** – Steer to move toward the average position of neighbors.

By combining these rules, the agents (often called *boids*) exhibit complex, lifelike group motion.

## 🛠️ Technologies Used

- **Unity Engine** – For game development and real-time simulation.
- **C#** – For scripting the behavior of the boids (agents).
- **Object-Oriented Programming (OOP)** – Used to structure the logic for separation, alignment, and cohesion.

## 🚀 Getting Started

To try the simulation locally:

1. Clone the repository:
   ```bash
   git clone https://github.com/LauraEnjuto/Flocking-Behavior.git
   ```
2. Open the project with **Unity 6** (6000.0.53f1).
3. Open `Assets/Scenes/Flocking Scene.unity` and press **Play**.

Tweak the flock from the `Flock Fishes Spawner` object, and the camera from the `CameraOrbit` component on the Main Camera.
