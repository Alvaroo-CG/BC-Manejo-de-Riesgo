# Business Central: Módulo de Gestión de Riesgos

Módulo dinámico para **Microsoft Dynamics 365 Business Central** que automatiza la calificación de riesgo de clientes basada en su saldo vivo.

## 🚀 Funcionalidades
- **Cálculo Automático**: Actualiza el nivel de riesgo (Bajo, Medio, Alto) tras registrar facturas de venta mediante suscriptores al `Sales-Post`.
- **Bloqueo Preventivo**: Impide la creación de nuevos documentos para clientes con riesgo **Alto** usando validación por eventos en tabla.
- **Configuración Dinámica**: Los umbrales de dinero son parametrizables por el usuario final mediante una tabla de Setup específica.
- **UI Enriquecida**: Estilos visuales (colores) en la lista de clientes según su estado de riesgo.

## 🛠️ Tecnologías
- **AL Language**
- **Event-Driven Architecture** (Subscribers/Publishers)
- **Singleton Pattern** (para la tabla de configuración)