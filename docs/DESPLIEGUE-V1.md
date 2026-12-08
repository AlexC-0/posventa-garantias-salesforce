# Composición y comprobación local de V1

API 68.0. Actualmente solo hay una Developer Edition compartida con otros proyectos. La verificación del 18/11/2026 describía una organización dedicada; esa evidencia no acredita identidad, aislamiento ni configuración actuales. No crear otra org. Este mantenimiento se limita al repositorio: sin autenticación, despliegues, cambios de perfiles/permisos, datos ni configuración remota.

## Composición y dependencias

`manifest/v1.xml` reúne 73 miembros explícitos, sin comodines ni destructivos. La conversión local comprueba su composición; **no acredita una instalación desde cero**. El 18/11/2026 se desplegaron incrementalmente cuatro componentes del informe sobre la base existente y pasaron 106/106 Apex secuenciales y 23/23 Jest. Esos resultados son históricos y no verifican los cambios locales posteriores.

Dependencias: CaseStatus → proceso/tipos y campos/validaciones; permisos personalizados y grupos → autorización y cola; modelo + cola → ciclo y Flow de entrada; servicio → adaptador y Flow de evaluación → acción/layout; Apex de consulta → LWC → FlexiPage → asignaciones de aplicación; grupo Responsable → carpeta View → informe. Metadata API resuelve las referencias del paquete conjunto.

Los manifiestos se denominan por sus componentes: modelo.xml, seguridad-comparticion.xml, seguridad-configuracion.xml, seguridad.xml, garantia.xml, ciclo.xml, consulta.xml e informe.xml. Se conservan miembros y versión API. No aplicarlos sucesivamente como paquetes históricos inmutables: apuntan a las fuentes finales y sus dependencias actuales.

## Comprobaciones locales

Desde la raíz, elegir un directorio temporal nuevo dentro de .local:

```powershell
sf project convert source --manifest manifest/v1.xml --output-dir .local/editorial-v1-package --json
npm run test:lwc
git diff --check
```

Contrastar los pares tipo/miembro y la versión de v1.xml con package.xml generado. Analizar XML, JSON, rutas, referencias y sintaxis PowerShell. Las comprobaciones de muestras usan datos en memoria; no ejecutar New-Demo, Test-Api ni scripts de seguridad/garantía contra Salesforce. Resultados y límites en [STATUS](STATUS.md).

## Condiciones para un encargo remoto posterior

Antes de cualquier conexión autorizada, comprobar organización y administrador contra la referencia privada. El alias histórico `p04-posventa-dev` no acredita identidad; usar siempre destino explícito. `scripts/P04-Common.ps1` ofrece `Assert-P04Target -ExpectedOrgId '<ID privado verificado>'`, que comprueba ID y Developer Edition, pero no acredita aislamiento ni ausencia de impacto en otros proyectos. No usar org display ni publicar autenticaciones.

CaseStatus, Admin y las reglas OWD/compartición afectan al entorno compartido. No desplegar manifest/v1.xml ni los manifiestos históricos completos allí. Un futuro cambio requiere comparar con el destino, conservar configuración ajena y preparar un paquete específico sin destructivos. Account Private depende de Opportunity Private; no aplicar esa política global como parte de una revisión de etiquetas. Admin contiene asignaciones de layouts, no una copia integral del perfil.

Conservar los ocho originales. New-Demo aborta ante AccountNumber existente; no renombrar datos remotos para adaptar etiquetas. Reutilizar P04_Minimo y no crear otra cuenta. Los scripts de preparación y limpieza modifican datos o permisos y requieren un encargo específico. No repetir demostraciones por rutina ni habilitar Login As para una revisión local.

Tras un despliegue específico autorizado quedarían por comprobar: etiquetas en app, selector LWC, página, acciones, Flows, cola, permisos y carpeta/informe; mensajes reales de validación/Apex; navegación y acceso ordinario. Las cinco suites Apex se ejecutarían secuencialmente con Test-Consulta para evitar bloqueos de fixtures compartidos, sin atribuirles de antemano el resultado histórico. Jest no prueba permisos ni integración real.

No hay workflow de GitHub Actions en la referencia 4b0d41c. No se declaran CI remota, producción, carga, concurrencia ni instalación limpia. Los procedimientos y resultados anteriores permanecen en [TESTING](TESTING.md), [ACEPTACION-V1](ACEPTACION-V1.md) y [STATUS](STATUS.md).
