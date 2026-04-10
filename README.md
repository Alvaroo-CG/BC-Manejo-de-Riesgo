# Business Central: Dynamic Risk Management Module 

Solución técnica para **Microsoft Dynamics 365 Business Central** que implementa una lógica de control de riesgos automatizada y preventiva.

## 🌟 Características Principales
- **Cálculo de Riesgo Dinámico**: Clasificación automática (Bajo, Medio, Alto) basada en el saldo vivo del cliente tras el registro de facturas.
- **Arquitectura Basada en Eventos**: Uso de suscriptores al `Sales-Post` para garantizar un acoplamiento débil con el estándar.
- **Bloqueo de Seguridad**: Validación en tiempo real que impide la creación de documentos de venta para clientes con riesgo crítico.
- **Configuración por Usuario**: Tabla de Setup tipo Singleton para definir umbrales de riesgo sin tocar código.

## 🛡️ Calidad y Testing (CI/CD Ready)
Este módulo incluye una **Codeunit de Test Automatizado** que garantiza la integridad de la solución:
- **Pruebas de Regresión**: Verificación automática del cambio de estado del cliente tras un registro contable.
- **Gestión de Datos Maestros**: El test incluye la creación de entornos controlados con validación de grupos contables, términos de pago y formas de pago.
- **Validación de Integridad**: Asegura que el flujo financiero de Business Central no se vea interrumpido por la personalización.

## 🛠️ Stack Tecnológico
- **Lenguaje**: AL
- **Plataforma**: Business Central
- **Metodología**: TDD simplificado.
