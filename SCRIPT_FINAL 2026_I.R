# 1. Instala los paquetes necesarios para la extracción de datos
install.packages("stringr") 
install.packages("readr")
install.packages("writexl")

# 2. Instala las librerias iniciales necesarias para la extracción de datos
library(stringr)
library(readr)
library(dplyr)
library(tibble)

# 3. Inicia la extracción de datos
file.choose() # Obtiene la dirección exacta de tu archivo por analizar, recuerda modificarlo según la ubicación en tu PC
texto <- read_file("C:\\Users\\LENOVO\\Desktop\\Josue\\Proyecto personales\\EXAMENES_2026_I\\AREA_A_2026_I\\SOL_Adm_UNMSM 2026-I - area A (1).txt")
temas <- str_extract_all(texto, "(?<=Tema:\\s).*")[[1]]
temas
df_temas <- data.frame(
  n_pregunta = seq_along(temas),
  tema = temas
)

df_temas <- df_temas %>% # Agrega una fila o filas si es que no extrajo todos los temas
  add_row(
    n_pregunta = 100, 
    tema = "Tema faltante"
  )

num_filas <- nrow(df_temas) # Obtiene el número total de filas

# 4. Define los patrones y las repeticiones (DEBEN coincidir en el ORDEN)
patron_cursos <- c("HV", "HM", "ARIT", "GEOM", "ALG","TRIG","LENG","LIT",
                   "PSIC","CIV","HP","HU","GEOG","ECO","FIL","FIS","QUI","BIO")
repeticiones_por_curso <- c(10, 10, 4, 3, 3, 2, 7, 4, 6, 4, 3, 2, 4, 4, 4, 5,
                            7, 8) # <--- Vector con las repeticiones específicas

# 5. Verifica que la suma de repeticiones sea igual al número de filas
#    (Opcional, pero muy recomendado)
if (sum(repeticiones_por_curso) != num_filas) {
  stop("La suma de las repeticiones no coincide con el número total de filas.")
}

df_temas <- df_temas %>%
  # 6. MUTATE: Agrega la columna CURSO usando 'times'
  mutate(
    AÑO = 2026,
    PROCESO = "2026_I",
    AREA = "A",
    CURSO = rep(
      x = patron_cursos,
      times = repeticiones_por_curso # <--- ¡Ajuste clave! Usar el vector de repeticiones
    )
  ) %>%
  # 7. SELECT: Reordena las columnas
  select(
    n_pregunta,
    AÑO,
    PROCESO,
    AREA,
    CURSO,
    tema
  )

# 8. Crea el archivo excel con los datos extraidos en tu PC
library(writexl)
write_xlsx(df_temas, "TEMAS_FREC_A_2026_I.xlsx") 
df_temas_A_2026_I <- df_temas # Crea un dataframe del área A_2026-I


### Repetirás el mismo proceso con el resto de las áreas, haciendo ###
### algunos ajustes según la cantidad de preguntas por curso según Área ###

#########   AREA B ####################
file.choose()
texto <- read_file("C:\\Users\\LENOVO\\Desktop\\Josue\\Proyecto personales\\EXAMENES_2026_I\\AREA_B_2026_I\\SOL_Adm_UNMSM 2026-I - area B (1).txt")
temas <- str_extract_all(texto, "(?<=Tema:\\s).*")[[1]]
temas
df_temas <- data.frame(
  n_pregunta = seq_along(temas),
  tema = temas
)

df_temas <- df_temas %>%
  add_row(
    n_pregunta = 100, 
    tema = "Tema faltante"
  )

num_filas <- nrow(df_temas) 

patron_cursos <- c("HV", "HM", "ARIT", "GEOM", "ALG","TRIG","LENG","LIT",
                   "PSIC","CIV","HP","HU","GEOG","ECO","FIL","FIS","QUI","BIO")
repeticiones_por_curso <- c(10, 10, 4, 4, 4, 3, 6, 4, 4, 4, 2, 2, 4, 4, 4, 7,
                            7, 7) 


if (sum(repeticiones_por_curso) != num_filas) {
  stop("La suma de las repeticiones no coincide con el número total de filas.")
}

df_temas <- df_temas %>%
  
  mutate(
    AÑO = 2026,
    PROCESO = "2026_I",
    AREA = "B",
    CURSO = rep(
      x = patron_cursos,
      times = repeticiones_por_curso 
    )
  ) %>%
  select(
    n_pregunta,
    AÑO,
    PROCESO,
    AREA,
    CURSO,
    tema
  )

library(writexl)
write_xlsx(df_temas, "TEMAS_FREC_B_2026_I.xlsx") 
df_temas_B_2026_I <- df_temas 


#########   AREA C ####################
file.choose()
texto <- read_file("C:\\Users\\LENOVO\\Desktop\\Josue\\Proyecto personales\\EXAMENES_2026_I\\AREA_C_2026_I\\SOL_Adm_UNMSM 2026-I - area C (1).txt")
temas <- str_extract_all(texto, "(?<=Tema:\\s).*")[[1]]
temas
df_temas <- data.frame(
  n_pregunta = seq_along(temas),
  tema = temas
)

df_temas <- df_temas %>%
  add_row(
    n_pregunta = 100, 
    tema = "Tema faltante"
  )

num_filas <- nrow(df_temas) 

patron_cursos <- c("HV", "HM", "ARIT", "GEOM", "ALG","TRIG","LENG","LIT",
                   "PSIC","CIV","HP","HU","GEOG","ECO","FIL","FIS","QUI","BIO")
repeticiones_por_curso <- c(10, 10, 4, 4, 4, 3, 7, 4, 4, 4, 3, 2, 4, 4, 4, 7,
                            6, 6) 


if (sum(repeticiones_por_curso) != num_filas) {
  stop("La suma de las repeticiones no coincide con el número total de filas.")
}

df_temas <- df_temas %>%
  
  mutate(
    AÑO = 2026,
    PROCESO = "2026_I",
    AREA = "C",
    CURSO = rep(
      x = patron_cursos,
      times = repeticiones_por_curso 
    )
  ) %>%
  select(
    n_pregunta,
    AÑO,
    PROCESO,
    AREA,
    CURSO,
    tema
  )

library(writexl)
write_xlsx(df_temas, "TEMAS_FREC_C_2026_I.xlsx") 
df_temas_C_2026_I <- df_temas 


#########   AREA D ####################
file.choose()
texto <- read_file("C:\\Users\\LENOVO\\Desktop\\Josue\\Proyecto personales\\EXAMENES_2026_I\\AREA_D_2026_I\\SOL_Adm_UNMSM 2026-I - area D (1).txt")
temas <- str_extract_all(texto, "(?<=Tema:\\s).*")[[1]]
temas
df_temas <- data.frame(
  n_pregunta = seq_along(temas),
  tema = temas
)


num_filas <- nrow(df_temas) 

patron_cursos <- c("HV", "HM", "ARIT", "GEOM", "ALG","TRIG","LENG","LIT",
                   "PSIC","CIV","HP","HU","GEOG","ECO","FIL","FIS","QUI","BIO")
repeticiones_por_curso <- c(10, 10, 4, 4, 4, 2, 8, 4, 6, 4, 3, 3, 4, 8, 4, 4,
                            4, 4) 


if (sum(repeticiones_por_curso) != num_filas) {
  stop("La suma de las repeticiones no coincide con el número total de filas.")
}

df_temas <- df_temas %>%
  
  mutate(
    AÑO = 2026,
    PROCESO = "2026_I",
    AREA = "D",
    CURSO = rep(
      x = patron_cursos,
      times = repeticiones_por_curso 
    )
  ) %>%
  select(
    n_pregunta,
    AÑO,
    PROCESO,
    AREA,
    CURSO,
    tema
  )

library(writexl)
write_xlsx(df_temas, "TEMAS_FREC_D_2026_I.xlsx") 
df_temas_D_2026_I <- df_temas


#########   AREA E ####################
file.choose()
texto <- read_file("C:\\Users\\LENOVO\\Desktop\\Josue\\Proyecto personales\\EXAMENES_2026_I\\AREA_E_2026_I\\SOL_Adm_UNMSM 2026-I - area E (1).txt")
temas <- str_extract_all(texto, "(?<=Tema:\\s).*")[[1]]
temas
df_temas <- data.frame(
  n_pregunta = seq_along(temas),
  tema = temas
)

num_filas <- nrow(df_temas) 

patron_cursos <- c("HV", "HM", "ARIT", "GEOM", "ALG","TRIG", "LENG","LIT",
                   "PSIC","CIV","HP","HU","GEOG","ECO","FIL","FIS","QUI","BIO")
repeticiones_por_curso <- c(10, 10, 2, 2, 2, 2, 8, 6, 6, 4, 5, 5, 5, 5, 6, 4,
                            4, 4) 


if (sum(repeticiones_por_curso) != num_filas) {
  stop("La suma de las repeticiones no coincide con el número total de filas.")
}

df_temas <- df_temas %>%
  
  mutate(
    AÑO = 2026,
    PROCESO = "2026_I",
    AREA = "E",
    CURSO = rep(
      x = patron_cursos,
      times = repeticiones_por_curso 
    )
  ) %>%
  select(
    n_pregunta,
    AÑO,
    PROCESO,
    AREA,
    CURSO,
    tema
  )

library(writexl)
write_xlsx(df_temas, "TEMAS_FREC_E_2026_I.xlsx") 
df_temas_E_2026_I <- df_temas


#########   AREA MH ####################
file.choose()
texto <- read_file("C:\\Users\\LENOVO\\Desktop\\Josue\\Proyecto personales\\EXAMENES_2026_I\\AREA_MH_2026_I\\SOL_Adm_UNMSM 2026-I - area MH (1).txt")
temas <- str_extract_all(texto, "(?<=Tema:\\s).*")[[1]]
temas
df_temas <- data.frame(
  n_pregunta = seq_along(temas),
  tema = temas
)

num_filas <- nrow(df_temas) 

patron_cursos <- c("HV", "HM", "ARIT", "GEOM", "ALG","TRIG","LENG","LIT",
                   "PSIC","CIV","HP","HU","GEOG","ECO","FIL","FIS","QUI","BIO")
repeticiones_por_curso <- c(10, 10, 4, 3, 3, 2, 7, 4, 6, 4, 3, 2, 4, 4, 4, 5,
                            7, 8) 


if (sum(repeticiones_por_curso) != num_filas) {
  stop("La suma de las repeticiones no coincide con el número total de filas.")
}

df_temas <- df_temas %>%
  
  mutate(
    AÑO = 2026,
    PROCESO = "2026_I",
    AREA = "MH",
    CURSO = rep(
      x = patron_cursos,
      times = repeticiones_por_curso 
    )
  ) %>%
  select(
    n_pregunta,
    AÑO,
    PROCESO,
    AREA,
    CURSO,
    tema
  )

library(writexl)
write_xlsx(df_temas, "TEMAS_FREC_MH_2026_I.xlsx") 
df_temas_MH_2026_I <- df_temas


#Unimos todos las tablas para obtener y descargar la tabla final

library(dplyr)
temas_2026_I_total <- bind_rows(
  df_temas_MH_2026_I,
  df_temas_A_2026_I,
  df_temas_B_2026_I,
  df_temas_C_2026_I,
  df_temas_D_2026_I,
  df_temas_E_2026_I
)

write_xlsx(temas_2026_I_total, "TEMAS_FREC_TOTAL_2026_I.xlsx")
