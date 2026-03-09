# Godot_FlickeringLights3D API Reference
Generated: 2026-03-09

A simple extension to omnilight3D that adds flickering. Useful for lights emitted by flames

## Class: FlickeringFireLight
**Inherits:** [OmniLight3D](https://docs.godotengine.org/en/stable/classes/class_omnilight3d.html)

A dynamic light script that uses 1D noise to simulate a flickering flame effect.

### ⚙️ Inspector Variables
| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| **base_energy** | `any` | `2.0 ## The median brightness level of the light.` | The median brightness level of the light. |
| **energy_variance** | `any` | `0.5 ## The maximum amount the energy can deviate from the base (up or down).` | The maximum amount the energy can deviate from the base (up or down). |
| **base_range** | `any` | `5.0 ## The median reach of the light in meters.` | The median reach of the light in meters. |
| **range_variance** | `any` | `1.0 ## The maximum amount the range can deviate from the base.` | The maximum amount the range can deviate from the base. |
| **speed** | `any` | `5.0 ## How fast the flicker fluctuates. Higher values create a frantic fire.` | How fast the flicker fluctuates. Higher values create a frantic fire. |

---

