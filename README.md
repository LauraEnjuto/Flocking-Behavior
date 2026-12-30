# Flocking Behavior

![Flocking Animation](./Flocking.gif)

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
