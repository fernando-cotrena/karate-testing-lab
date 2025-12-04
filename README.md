# Karate Testing Lab

Proyecto de pruebas automatizadas usando **Karate** (API + Features) con **Gradle**.

## Estructura del proyecto

project-root/
├─ build.gradle
├─ src/
│ └─ test/
│ ├─ java/
│ │ └─ com/example/tests/
│ │ └─ TestRunner.java
│ └─ resources/
│ ├─ karate-config.js
│ └─ com/example/tests/ProductSearch.feature

bash
Copiar código

- `karate-config.js`: configuración global, define `baseUrl` según el entorno (`local` o `dev`).  
- `TestRunner.java`: runner JUnit 5 que ejecuta los Features.  
- `*.feature`: escenarios de prueba API/UI.

## Configuración de entornos

En `karate-config.js`:

```javascript
var env = karate.env || 'local';

if (env === 'local') return { baseUrl: 'http://localhost:8080' };
if (env === 'dev')   return { baseUrl: 'https://automationexercise.com/api' };
Por defecto se ejecuta en local.

karate.env se define desde Gradle (tasks karateLocal y karateDev).

Ejecutar tests
Local
./gradlew karateLocal

Dev
./gradlew karateDev

Todos los tests
./gradlew test

Reportes
Los reportes se generan automáticamente en:

target/karate-reports

HTML de resultados por Feature.

JSON estilo Cucumber (karate.outputCucumberJson) para integraciones CI/CD.

Para limpiar reportes anteriores, Gradle borra la carpeta antes de cada ejecución (doFirst { delete "build/karate-reports" }).

