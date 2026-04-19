# 🧠 MIND-LINK (iOS App)

> Tu espacio seguro para el bienestar emocional. Proyecto desarrollado para hackatón.

MIND-LINK es una aplicación nativa para iOS diseñada para acompañar a estudiantes en su cuidado de la salud mental, facilitando el monitoreo clínico y sirviendo como puente de comunicación segura con profesionales de la psicología.

La regla de oro de este proyecto es la **Privacidad por Diseño**: entendemos que un diario emocional contiene información altamente sensible. Por ello, todo el procesamiento de voz y texto ocurre de manera estrictamente local en el dispositivo.

## ✨ Características Principales (MVP)

* **Check-in Express (10 seg):** Registro diario rápido del estado de ánimo para generar métricas visuales y tendencias.
* **Diario Expresivo y Dictado Seguro:** Un espacio seguro con prompts guiados. Los estudiantes pueden escribir o usar el micrófono del iPhone para desahogarse.
* **Síntesis con IA Local (On-Device):** Usando el poder del hardware de Apple, un LLM local lee el diario y extrae únicamente de 3 a 5 "temas clave" de forma totalmente anónima (ej. *ansiedad por exámenes*, *problemas de sueño*). **El texto crudo o el audio jamás abandonan el iPhone.**
* **Agenda de Citas:** Gestión de próximas sesiones con el psicólogo e integración nativa para añadir recordatorios a Apple Wallet.
* **Botón SOS:** Acceso inmediato a un plan de seguridad y líneas de crisis directamente en la navegación principal.

## 🏗️ Arquitectura y Stack Tecnológico

Este repositorio contiene únicamente el **Frontend (Cliente iOS)** de la plataforma MIND-LINK.

* **UI Framework:** SwiftUI
* **Lenguaje:** Swift
* **Almacenamiento Local:** SwiftData / CoreData (para mantener diarios e historial seguros en el dispositivo).
* **Ecosistema:** El proyecto se comunica vía peticiones HTTP (`URLSession`) con una API RESTful construida en **Node.js** y Express, enviando *únicamente* los datos anonimizados para el portal del psicólogo.

## 🚀 Requisitos Previos

Para correr este proyecto en tu entorno local, necesitas:

* Una Mac con Apple Silicon (M1/M2/M3) o Intel.
* **macOS** (Versión Sonoma o superior recomendada).
* **Xcode 15** o superior.
* Un simulador de iPhone ejecutando iOS 17+.

## 🛠️ Instalación y Uso

1.  **Clona este repositorio** en tu máquina local:
    ```bash
    git clone [https://github.com/tu-usuario/mindlink-ios.git](https://github.com/tu-usuario/mindlink-ios.git)
    ```
2.  Navega al directorio del proyecto:
    ```bash
    cd mindlink-ios
    ```
3.  **Abre el proyecto en Xcode:** Haz doble clic en el archivo `MIND-LINK.xcodeproj`.
4.  En la barra superior de Xcode, selecciona tu simulador preferido (ej. iPhone 15 Pro).
5.  Presiona el botón de **Play** (▶) o usa el atajo `Cmd + R` para compilar y correr la aplicación.

## 👨‍💻 Autor

* [**Alfonso Zendejas**](https://www.linkedin.com/in/omar-alfonso-zendejas-labias-543b95234/)
* Estudiante de Ingeniería en Computación & Full Stack Dev para Fundación en USA