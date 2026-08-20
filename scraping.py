import pandas as pd
import requests  # Importa la librería para enviar solicitudes al servidor
from bs4 import BeautifulSoup  # Importa la librería para analizar la página web
# URL de la página que contiene la tabla con los registros meteorológicos.
URL = 'https://practicum-content.s3.us-west-1.amazonaws.com/data-analyst-eng/moved_chicago_weather_2017.html'
req = requests.get(URL)  # solicitud GET
soup = BeautifulSoup(req.text, 'lxml')

table = soup.find('table', attrs={"id": "weather_records"})# Localiza la tabla "weather_records".

# Extrae los nombres de las columnas de la tabla.
heading_table = []
for row in table.find_all('th'):
    heading_table.append(row.text)

# Extrae el contenido de cada fila (excepto el encabezado).
content = []
for row in table.find_all('tr'):
    if not row.find_all('th'):
        content.append([element.text for element in row.find_all('td')])

# Crea el DataFrame utilizando los datos y los nombres de las columnas extraídos
weather_records = pd.DataFrame(content, columns=heading_table)

# Muestra el DataFrame completo.
print(weather_records)