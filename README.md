# FitStudIA – Recomendador Inteligente de Rutinas de Estudio y Fitness

Sistema modular por consola desarrollado en **Python 3.10+** que recopila los parámetros individuales del usuario (enfoque, nivel actual, edad, disponibilidad horaria diaria y objetivo principal) y los procesa mediante la **API de Google Gemini** para generar un plan semanal estructurado día por día.

**Autor:** Eddy Pinto  
**Institución:** Instituto Universitario de Tecnología Elías Calixto Pompa (IUTECP)  
**Asignatura:** Programación III

---

## Características Principales

- **Inicio automatizado con un clic:** Incluye un lanzador (`iniciar.bat`) y auto-configuración en `main.py` que crea el entorno virtual, instala las dependencias y solicita la clave API en el primer arranque sin requerir comandos manuales.
- **Menú interactivo:** Captura de perfil mediante estructuras modernas `match/case`.
- **Validación robusta:** Control de rangos y tipos de datos con bucles `while`, condicionales `if/else` y captura de excepciones `try/except ValueError`.
- **Integración con Google Gemini API:** Uso de `gemini-4-hydrogen` como modelo principal de baja latencia, con conmutación automática hacia modelos de respaldo (`gemini-3.5-flash-lite`, `gemini-3.1-flash-lite`, `gemini-3.8-flash`) ante tiempos de espera agotados o picos de demanda.
- **Salida estructurada y exportación:** Recorrido semanal mediante ciclos `for` anidados y guardado local en formato `.txt` o `.json`.
- **Pruebas unitarias:** Suite automatizada (`unittest`) que certifica los casos de prueba TC-01 a TC-05.

---

## Estructura del Proyecto

```text
fitstudy_planner/
├── config/
│   └── settings.py          # Lectura de API Key desde .env y configuración de modelos
├── services/
│   └── ai_service.py        # Conexión con Google Gemini API, prompt JSON y respaldo automático
├── utils/
│   └── validators.py        # Validaciones de entrada con while, if/else y ValueError
├── modules/
│   └── planner.py           # Captura de perfil, impresión semanal y exportación .txt/.json
├── tests/
│   └── test_planner.py      # Scripts de prueba automatizados (TC-01 a TC-05)
├── .env.example             # Plantilla de configuración de variables de entorno
├── .gitignore               # Exclusión de entorno virtual y credenciales privadas
├── iniciar.bat              # Lanzador automático de doble clic para Windows
├── main.py                  # Punto de entrada y auto-configuración de FitStudIA
├── requirements.txt         # Dependencias requeridas (google-genai, python-dotenv)
└── README.md                # Documentación del proyecto
```

---

## Ejecución Rápida (Recomendada para Windows)

1. Descarga el proyecto (botón **Code > Download ZIP** y descomprime, o clona con `git clone https://github.com/caracas6578-droid/FitStudIA.git`).
2. Haz doble clic sobre el archivo **`iniciar.bat`**.
3. En la primera ejecución, el sistema preparará el entorno automáticamente y te pedirá pegar tu **`GEMINI_API_KEY`** una única vez (se guardará de forma segura en un archivo `.env` local).

---

## Instalación Manual y Pruebas Unitarias (Opcional)

Si deseas ejecutar la suite de pruebas o iniciar el sistema manualmente desde la terminal:

```powershell
# 1. Crear y activar entorno virtual
python -m venv venv
.\venv\Scripts\Activate.ps1

# 2. Instalar dependencias
pip install -r requirements.txt

# 3. Ejecutar pruebas unitarias (TC-01 a TC-05)
python -m unittest discover -s tests -v

# 4. Iniciar la aplicación
python main.py
```
