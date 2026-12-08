# Atención posventa y seguimiento de garantías en Salesforce

Aplicación interna para registrar incidencias de productos, repartir el trabajo de posventa, evaluar una garantía simulada y seguir cada caso hasta su resolución. Solo utiliza datos ficticios.

## V1 implementada

- Clientes, contactos, productos y casos sobre Account, Contact, Asset y Case, con relaciones y validaciones propias de P04.
- Entrada de casos a una cola, toma y asignación autorizadas, seguimiento y cierre protegido también en servidor.
- Evaluación explícita respecto a la incidencia. Guarda resultado, motivo y fechas utilizadas; corregir el producto no recalcula el histórico.
- LWC de consulta: producto actual, evaluación registrada y hasta cinco casos relacionados accesibles. **Actualizar** recupera datos después de evaluar o editar; no calcula ni escribe.
- Informe estándar **Casos de posventa pendientes**, en carpeta **Informes de posventa**: tres estados abiertos, cola y personas, agrupación por estado/propietario, recuentos y detalles antiguos primero. Sin límite temporal. Excluye cerrados y clientes ajenos.
- Permisos por función, compartición y CRUD/FLS. Responsable consulta y ejecuta el informe mediante carpeta View y RunReports, sin administrar su definición.

La configuración estándar aporta objetos, validaciones, acciones, seguridad e informe. Flow coordina entrada y evaluación; Apex centraliza autorización, integridad, garantía y ciclo. El LWC presenta datos autorizados sin duplicar esas reglas.

Las etiquetas descritas corresponden al árbol local y están pendientes de despliegue y comprobación en la interfaz real.

## Desplegar, probar y demostrar

1. Consultar [DESPLIEGUE-V1](docs/DESPLIEGUE-V1.md): composición, dependencias y conversión local del manifiesto. La única org disponible actualmente es compartida; este mantenimiento no autoriza despliegues ni cambios remotos. La instalación desde cero no está acreditada.
2. Ejecutar Jest localmente con `npm run test:lwc`. Las cinco suites Apex se ejecutan **secuencialmente** con `scripts/Test-Consulta.ps1` solo en un encargo remoto específico, tras verificar el destino. [TESTING](docs/TESTING.md) distingue comprobaciones locales e históricas.
3. Abrir **Posventa y garantías → Cases** para el recorrido y **Reports → All Folders → Informes de posventa** para el informe. Seguir el [guion de cinco minutos](docs/DEMO-V1.md); preparación y restauración son pasos separados.

Validación integrada de V1 (18/11/2026): despliegue incremental de cuatro componentes, **106/106 Apex y 23/23 Jest** satisfactorios. El informe y el recorrido integrado se contrastaron entonces en Salesforce con el usuario ordinario. La [matriz de doce criterios](docs/ACEPTACION-V1.md) relaciona implementación, evidencia y límites. [STATUS](docs/STATUS.md) registra resultados, restauración y estado de entrega.

## Documentación funcional

- [Alcance y criterios](docs/PROJECT_BRIEF.md), [modelo](docs/DATA_MODEL.md) y [seguridad](docs/SECURITY.md).
- [Garantía](docs/GARANTIA.md), [ciclo y cierre](docs/CICLO.md), [consulta LWC](docs/CONSULTA.md) e [informe](docs/INFORME.md).
- [Entorno e histórico](docs/ENVIRONMENT.md) e [instrucciones](AGENTS.md).

## Entorno y entrega

Repositorio [AlexC-0/posventa-garantias-salesforce](https://github.com/AlexC-0/posventa-garantias-salesforce), rama main. Las pruebas del 18/11/2026 corresponden a la versión desplegada entonces en la organización descrita como dedicada; no validan los cambios locales posteriores. No hay workflow de GitHub Actions en la referencia 4b0d41c.

API 68.0, alias histórico de destino explícito `p04-posventa-dev`, CLI 2.158.7, Node 24.13.0, npm 11.6.2 y runner oficial sfdx-lwc-jest 8.0.0. Herramientas y dependencias conservadas, sin nuevas instalaciones.

Garantía simulada, sin interpretación contractual ni uso productivo. No se acreditan carga, concurrencia real, móvil, integraciones, comunicaciones, métricas de negocio ni instalación limpia.
