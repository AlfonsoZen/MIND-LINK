# Contexto del Proyecto: MIND-LINK

## Resumen Ejecutivo
MIND-LINK es una aplicación nativa para iOS diseñada para acompañar a estudiantes en su salud mental y actuar como puente con un psicólogo profesional. El núcleo del producto es la **Privacidad por Diseño**: todo el procesamiento de texto y voz ocurre localmente en el iPhone usando los Foundation Models de Apple. El texto crudo jamás viaja a la nube.

## Arquitectura y Stack Tecnológico
* **Frontend (Estudiantes):** Aplicación nativa en iOS usando SwiftUI.
* **Almacenamiento Local (iOS):** SwiftData / CoreData para guardar entradas completas del diario y transcripciones de voz (datos sensibles).
* **Backend (Profesionales):** API RESTful en Node.js conectada a MongoDB.
* **Flujo de Datos Seguro:** La app de iOS usa el LLM local para resumir el diario del estudiante en "3 a 5 temas clave anonimizados" y una tendencia numérica. Solo este resumen ligero y anónimo se envía mediante `URLSession` al servidor en Node.js para que el psicólogo lo vea en su portal web.

## Reglas de Diseño (UI/UX)
* **Estilo:** Apple Human Interface Guidelines (Nativo, limpio, minimalista).
* **Componentes:** Uso intensivo de tarjetas con esquinas muy redondeadas (`cornerRadius: 30`), fondos gris claro (`UIColor.systemGray6`), sombras muy sutiles, y botones anchos tipo píldora (`Capsule()`).
* **Iconografía:** Uso exclusivo de SF Symbols nativos de Apple.

## Vistas Principales (MVP)
1.  **View 02 - Home Dashboard:** Pantalla principal con saludo gigante, tarjeta de clima emocional (gradiente), botón de check-in rápido, y accesos directos al diario y próxima cita.
2.  **View 04 - Journal (Diario Expresivo):** Interfaz para escribir o dictar por voz, con sugerencias (prompts) integradas y un botón para procesar el resumen localmente con IA.
3.  **View 07 - Appointments (Citas):** Agenda para visualizar la próxima sesión confirmada (integración con Apple Wallet) y un grid de horarios para reservar una nueva cita.
4.  **View 08 - Safety Plan (SOS):** Pantalla de emergencia accesible en todo momento para prevención de crisis.