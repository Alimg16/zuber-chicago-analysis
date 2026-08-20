# zuber-chicago-analysis
Descripción del proyecto

Este proyecto analiza datos de viajes en taxi en Chicago para Zuber, una empresa ficticia de viajes compartidos que busca ingresar al mercado de la ciudad.

El proyecto se desarrolló en tres etapas. Primero realicé web scraping con Python y BeautifulSoup para extraer información meteorológica de Chicago. Después utilicé SQL para consultar y preparar datos sobre compañías de taxi, viajes, ubicaciones y condiciones climáticas. Finalmente, analicé los resultados en Python mediante pandas y visualizaciones, y realicé una prueba de hipótesis para determinar si la duración promedio de los viajes entre el Loop y el Aeropuerto Internacional O'Hare difiere según las condiciones meteorológicas.

Objetivo

El objetivo del análisis es identificar patrones que permitan comprender mejor el mercado de viajes en taxi en Chicago y algunos de los factores relacionados con su operación.

En particular, se busca:

Analizar la distribución de viajes entre las diferentes compañías de taxis.
Identificar los barrios con mayor promedio de viajes finalizados.
Explorar la concentración de viajes entre compañías y destinos.
Evaluar si existen diferencias estadísticamente significativas en la duración promedio de los viajes entre el Loop y el Aeropuerto Internacional O'Hare según las condiciones meteorológicas.
Tecnologías utilizadas
SQL — consultas, filtrado, agregaciones, JOIN, CASE y manipulación de fechas.
Python — análisis y procesamiento de datos.
pandas — exploración y transformación de datos.
Matplotlib — visualización de resultados.
SciPy — prueba estadística de hipótesis.
BeautifulSoup — extracción de datos desde HTML.
Requests — obtención del contenido de la página web.
Jupyter Notebook — desarrollo y documentación del análisis.
Estructura del repositorio
zuber-chicago-analysis/
│
├── README.md
├── scraping.py
├── queries.sql
├── zuber_analysis.ipynb
├── requirements.txt
├── .gitignore
│
└── datasets/
    ├── project_sql_result_01.csv
    ├── project_sql_result_04.csv
    └── project_sql_result_07.csv
scraping.py: extracción de información meteorológica mediante web scraping.
queries.sql: consultas utilizadas para extraer y preparar la información de la base de datos.
zuber_analysis.ipynb: análisis exploratorio, visualizaciones, prueba de hipótesis y conclusiones.
data/: conjuntos de datos utilizados en el análisis realizado en Python.
requirements.txt: dependencias necesarias para ejecutar el proyecto.
Metodología
1. Web scraping

Se obtuvieron registros meteorológicos de Chicago correspondientes a noviembre de 2017 desde una página web proporcionada para el proyecto.

La tabla HTML fue localizada y procesada utilizando Requests, BeautifulSoup y pandas, obteniendo información sobre fecha, hora, temperatura y descripción de las condiciones meteorológicas.

El código utilizado para esta etapa se encuentra en scraping.py.

2. Extracción y preparación con SQL

Se realizaron consultas SQL sobre una base de datos con información de compañías de taxis, viajes, barrios y condiciones meteorológicas.

Las consultas incluyeron:

Conteo de viajes por compañía.
Filtrado de compañías mediante patrones de texto.
Agrupación de compañías según su volumen de viajes.
Identificación de los barrios Loop y O'Hare.
Clasificación de las condiciones meteorológicas como Good o Bad.
Unión de viajes con registros meteorológicos mediante fecha y hora.
Selección de viajes realizados los sábados entre el Loop y O'Hare.

Las consultas utilizadas se encuentran documentadas en queries.sql.

3. Análisis exploratorio

Los resultados obtenidos se analizaron posteriormente con Python.

Se verificaron:

Tipos de datos.
Valores ausentes.
Registros duplicados.
Distribución de viajes entre compañías.
Barrios con mayor promedio de viajes finalizados.
Diferencias entre las principales posiciones de los rankings.

También se identificaron los 10 barrios con mayor promedio de viajes finalizados durante noviembre de 2017.

4. Visualización

Se utilizaron gráficos de barras para analizar:

El número de viajes de las principales compañías de taxis.
Los 10 barrios con mayor promedio de viajes finalizados.

Para facilitar la interpretación del mercado, las 15 compañías con mayor número de viajes se mostraron individualmente y las empresas restantes se agruparon en la categoría Other.

5. Prueba de hipótesis

Se evaluó la siguiente hipótesis:

La duración promedio de los viajes desde el Loop hasta el Aeropuerto Internacional O'Hare cambia los sábados con malas condiciones meteorológicas.

Las hipótesis estadísticas fueron:

H₀: la duración promedio de los viajes es igual entre los sábados con condiciones meteorológicas Good y Bad.
H₁: la duración promedio de los viajes es diferente entre ambos grupos.

Se utilizó una prueba t de Welch para dos muestras independientes, ya que los grupos tenían tamaños diferentes y no se asumió igualdad de varianzas.

Se estableció un nivel de significancia de:

α = 0.05

Principales resultados
Compañías de taxis

Flash Cab registró el mayor número de viajes durante el periodo analizado, con 19,558 viajes, seguida por Taxi Affiliation Services con 11,422.

Las 49 compañías agrupadas como Other acumularon conjuntamente 19,876 viajes. Esto muestra un mercado en el que existen algunos operadores con un volumen elevado de viajes junto con numerosos competidores de menor tamaño.

Barrios de destino

Loop presentó el mayor promedio de viajes finalizados, con aproximadamente 10,727.47, seguido por River North, Streeterville y West Loop.

El promedio registrado en Loop fue aproximadamente 8.5 veces mayor que el de Sheffield & DePaul, el décimo barrio del ranking, mostrando una fuerte concentración de los destinos en determinadas zonas de Chicago.

Condiciones meteorológicas

La duración promedio de los viajes fue de aproximadamente:

2,427 segundos en condiciones Bad.
2,000 segundos en condiciones Good.

La diferencia observada fue de aproximadamente 428 segundos, equivalentes a 7.1 minutos.

La prueba t de Welch produjo un valor p de aproximadamente:

6.74 × 10⁻¹²

Al ser considerablemente menor que α = 0.05, se rechazó la hipótesis nula. Existe evidencia estadísticamente significativa de que la duración promedio de los viajes entre el Loop y O'Hare difiere según las condiciones meteorológicas analizadas.

Conclusiones

El análisis permitió identificar una concentración importante de viajes tanto entre determinadas compañías de taxis como entre algunos barrios de Chicago. Flash Cab destacó como la compañía individual con mayor número de viajes, mientras que Loop presentó el mayor promedio de viajes finalizados.

Los resultados también muestran una diferencia estadísticamente significativa en la duración promedio de los viajes entre el Loop y O'Hare según las condiciones meteorológicas. En los datos analizados, los viajes realizados durante condiciones de lluvia o tormenta tuvieron una mayor duración promedio.

Estos resultados pueden servir como punto de partida para comprender la estructura competitiva del mercado, identificar zonas con alta actividad y considerar el clima como un factor relacionado con los tiempos de viaje.

Sin embargo, el análisis presenta limitaciones. Los datos sobre barrios corresponden a destinos de los viajes, por lo que sería necesario incorporar información sobre puntos de origen, horarios, tarifas, disponibilidad de vehículos y demanda para desarrollar recomendaciones operativas más precisas. Asimismo, la relación estadística observada entre clima y duración de los viajes no implica por sí sola una relación causal.

Cómo ejecutar el proyecto
1. Clonar el repositorio
git clone URL_DEL_REPOSITORIO
cd zuber-chicago-analysis
2. Crear un entorno virtual
python -m venv .venv

En Windows:

.venv\Scripts\activate

En macOS/Linux:

source .venv/bin/activate
3. Instalar las dependencias
pip install -r requirements.txt
4. Ejecutar el análisis

Inicia Jupyter Notebook:

jupyter notebook

Después abre:

zuber_analysis.ipynb

y ejecuta las celdas en orden.

El script de web scraping puede ejecutarse independientemente mediante:

python scraping.py

Nota: las consultas incluidas en queries.sql fueron desarrolladas sobre la base de datos proporcionada para el proyecto. La base de datos original no forma parte de este repositorio; los archivos CSV de datasets/ contienen los datos utilizados para reproducir la etapa de análisis en Python.
