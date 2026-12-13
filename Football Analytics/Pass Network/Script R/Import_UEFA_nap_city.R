library(dplyr)
library(tidyr)

# ============================================================
# NAPOLI - MATRICE PASSAGGI UEFA
# ============================================================

maglie_napoli <- c(
  32, 6, 8, 11, 13, 17, 19, 21, 31, 37, 70
)

matrice_napoli <- matrix(
  c(
    0, 1, 1, 2,13, 4, 1, 1, 3, 1, 1,
    2, 0, 6, 4, 6, 7, 1, 7, 3, 3, 5,
    1, 8, 0, 4, 5, 5, 2, 1, 2, 1, 3,
    4, 5, 3, 0, 3, 2, 3, 8, 4, 3, 3,
    8, 5, 4, 1, 0, 8, 1, 2,10, 2, 5,
    1, 5, 9, 3, 4, 0, 0, 0, 2, 1, 4,
    0, 0, 0, 3, 1, 0, 0, 0, 1, 1, 1,
    0, 3, 1, 5, 0, 0, 1, 0, 1,10, 1,
    10, 2, 0, 1, 6, 2, 3, 9, 0, 3, 0,
    1, 4, 2, 8, 0, 0, 0, 7, 6, 0, 0,
    0, 2, 3, 2, 2, 2, 1, 0, 1, 2, 0
  ),
  nrow = 11,
  ncol = 11,
  byrow = TRUE,
  dimnames = list(maglie_napoli, maglie_napoli)
)

# ============================================================
# MANCHESTER CITY - MATRICE PASSAGGI UEFA
# ============================================================

maglie_city <- c(
  1, 5, 6, 9, 10, 17, 24, 27, 32, 33, 37
)

matrice_city <- matrix(
  c(
    0, 1, 6, 2, 2, 1, 6, 1, 2, 1, 0,
    0, 0, 5, 3,17, 3, 4,11,11, 4, 0,
    4,10, 0, 0, 6, 3,26,21, 7, 6, 2,
    0, 2, 0, 0, 0, 0, 0, 0, 2, 1, 0,
    1,15, 7, 0, 0, 3, 3,20, 7, 2, 2,
    1, 5, 2, 0, 8, 0, 6, 6, 0, 6, 7,
    3, 4,16, 0, 4, 7, 0,14, 4,13, 9,
    2,23,21, 0,19, 3, 4, 0, 5, 3, 1,
    1, 6, 3, 0,11, 2, 6, 9, 0, 4, 4,
    2, 3, 6, 1, 1,11, 9, 3, 5, 0,11,
    0, 1, 2, 0, 4, 9, 7, 0, 2, 6, 0
  ),
  nrow = 11,
  ncol = 11,
  byrow = TRUE,
  dimnames = list(maglie_city, maglie_city)
)

# ============================================================
# ANAGRAFICA GIOCATORI
# ============================================================

players_napoli <- data.frame(
  maglia = maglie_napoli,
  name = c(
    "Milinkovic-Savic",
    "Gilmour",
    "McTominay",
    "De Bruyne",
    "Rrahmani",
    "Olivera",
    "Hojlund",
    "Politano",
    "Beukema",
    "Spinazzola",
    "Lang"
  )
)

players_city <- data.frame(
  maglia = maglie_city,
  name = c(
    "Donnarumma",
    "Anderson",
    "Guehi",
    "Haaland",
    "Cherki",
    "Fernandez",
    "Gvardiol",
    "Matheus Nunes",
    "Bouaddi",
    "O'Reilly",
    "Allan Elias"
  )
)

# ============================================================
# CONVERSIONE MATRICI IN FORMATO LONG
# ============================================================

passes_napoli <- matrice_to_long(matrice_napoli)
passes_city <- matrice_to_long(matrice_city)

# Associazione dei nomi
passes_napoli <- aggiungi_nomi(
  passes_napoli, players_napoli
)

passes_city <- aggiungi_nomi(
  passes_city, players_city
)

# ============================================================
# STATISTICHE INDIVIDUALI
# ============================================================

stats_napoli <- calcola_statistiche(
  matrice_napoli, players_napoli
)

stats_city <- calcola_statistiche(
  matrice_city, players_city
)

View(stats_napoli)
View(stats_city)

# Dimensioni matrici
dim(matrice_napoli)
dim(matrice_city)

# Totale passaggi tra titolari
sum(matrice_napoli)
sum(matrice_city)

# Coerenza conversione matrici
sum(matrice_napoli) == sum(passes_napoli$n)
sum(matrice_city) == sum(passes_city$n)

# Controllo volume complessivo
sum(stats_napoli$vol) == 2 * sum(matrice_napoli)
sum(stats_city$vol) == 2 * sum(matrice_city)

# Valori mancanti
anyNA(stats_napoli)
anyNA(stats_city)

