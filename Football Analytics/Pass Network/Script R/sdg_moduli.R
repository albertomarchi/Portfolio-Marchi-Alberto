# ============================================================
# sdg_moduli.R
# Funzioni per la creazione del dataframe players
# per ogni sistema di gioco (sdg)
# Convenzione coordinate: x = profondità (0-100), y = larghezza (0-100)
# _s = variante sfalsata
# ============================================================


# ------------------------------------------------------------
# 3-5-2
# ------------------------------------------------------------

sdg_352 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Esterno_Dx", "Mezzala_Dx", "Mediano", "Mezzala_Sx", "Esterno_Sx",
             "Attaccante_Dx", "Attaccante_Sx"),
    x = c(8,
          22, 22, 22,
          50, 50, 50, 50, 50,
          82, 82),
    y = c(50,
          20, 50, 80,
          10, 30, 50, 70, 90,
          35, 65),
    stringsAsFactors = FALSE
  )
}

sdg_352_s <- function() {
  # Variante sfalsata: 3 mediani centrali + 2 esterni più avanzati
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Mezzala_Dx", "Mediano_Dx", "Mediano_Sx", "Mezzala_Sx",
             "Esterno_Cx",
             "Attaccante_Dx", "Attaccante_Sx"),
    x = c(8,
          22, 22, 22,
          48, 48, 48, 48,
          58,
          82, 82),
    y = c(50,
          20, 50, 80,
          15, 38, 62, 85,
          50,
          35, 65),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 3-4-3
# ------------------------------------------------------------

sdg_343 <- function() {
  # Centrocampo a 4 piatto
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Esterno_Dx", "Mediano_Dx", "Mediano_Sx", "Esterno_Sx",
             "Ala_Dx", "Centravanti", "Ala_Sx"),
    x = c(8,
          22, 22, 22,
          50, 50, 50, 50,
          82, 82, 82),
    y = c(50,
          20, 50, 80,
          10, 35, 65, 90,
          20, 50, 80),
    stringsAsFactors = FALSE
  )
}

sdg_343_s <- function() {
  # Variante sfalsata: 2 mediani bassi + 2 mezzali alte
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Mediano_Dx", "Mediano_Sx",
             "Mezzala_Dx", "Mezzala_Sx",
             "Ala_Dx", "Centravanti", "Ala_Sx"),
    x = c(8,
          22, 22, 22,
          44, 44,
          58, 58,
          82, 82, 82),
    y = c(50,
          20, 50, 80,
          35, 65,
          20, 80,
          20, 50, 80),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 3-4-2-1
# ------------------------------------------------------------

sdg_3421 <- function() {
  # Centrocampo a 4 piatto + 2 trequartisti
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Esterno_Dx", "Mediano_Dx", "Mediano_Sx", "Esterno_Sx",
             "Trequartista_Dx", "Trequartista_Sx",
             "Centravanti"),
    x = c(8,
          22, 22, 22,
          48, 48, 48, 48,
          65, 65,
          82),
    y = c(50,
          20, 50, 80,
          10, 35, 65, 90,
          35, 65,
          50),
    stringsAsFactors = FALSE
  )
}

sdg_3421_s <- function() {
  # Variante sfalsata: 2 mediani + 2 esterni più avanzati + 2 trequartisti
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Mediano_Dx", "Mediano_Sx",
             "Esterno_Dx", "Esterno_Sx",
             "Trequartista_Dx", "Trequartista_Sx",
             "Centravanti"),
    x = c(8,
          22, 22, 22,
          44, 44,
          55, 55,
          67, 67,
          82),
    y = c(50,
          20, 50, 80,
          35, 65,
          10, 90,
          35, 65,
          50),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 3-3-1-3
# ------------------------------------------------------------

sdg_3313 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Mediano_Dx", "Mediano_Cx", "Mediano_Sx",
             "Trequartista",
             "Ala_Dx", "Centravanti", "Ala_Sx"),
    x = c(8,
          22, 22, 22,
          45, 45, 45,
          62,
          82, 82, 82),
    y = c(50,
          20, 50, 80,
          20, 50, 80,
          50,
          20, 50, 80),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 4-4-2
# ------------------------------------------------------------

sdg_442 <- function() {
  # Centrocampo a 4 piatto
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Terzino_Dx", "Difensore_Dx", "Difensore_Sx", "Terzino_Sx",
             "Esterno_Dx", "Mediano_Dx", "Mediano_Sx", "Esterno_Sx",
             "Attaccante_Dx", "Attaccante_Sx"),
    x = c(8,
          22, 22, 22, 22,
          50, 50, 50, 50,
          82, 82),
    y = c(50,
          15, 38, 62, 85,
          10, 35, 65, 90,
          35, 65),
    stringsAsFactors = FALSE
  )
}

sdg_442_s <- function() {
  # Variante sfalsata: 2 mediani bassi + 2 mezzali alte
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Terzino_Dx", "Difensore_Dx", "Difensore_Sx", "Terzino_Sx",
             "Mediano_Dx", "Mediano_Sx",
             "Mezzala_Dx", "Mezzala_Sx",
             "Attaccante_Dx", "Attaccante_Sx"),
    x = c(8,
          22, 22, 22, 22,
          44, 44,
          58, 58,
          82, 82),
    y = c(50,
          15, 38, 62, 85,
          35, 65,
          20, 80,
          35, 65),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 4-3-3
# ------------------------------------------------------------

sdg_433 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Terzino_Dx", "Difensore_Dx", "Difensore_Sx", "Terzino_Sx",
             "Mezzala_Dx", "Mediano", "Mezzala_Sx",
             "Ala_Dx", "Centravanti", "Ala_Sx"),
    x = c(8,
          22, 22, 22, 22,
          50, 50, 50,
          82, 82, 82),
    y = c(50,
          15, 38, 62, 85,
          20, 50, 80,
          20, 50, 80),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 4-2-3-1
# ------------------------------------------------------------

sdg_4231 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Terzino_Dx", "Difensore_Dx", "Difensore_Sx", "Terzino_Sx",
             "Mediano_Dx", "Mediano_Sx",
             "Trequartista_Dx", "Trequartista_Cx", "Trequartista_Sx",
             "Centravanti"),
    x = c(8,
          22, 22, 22, 22,
          42, 42,
          62, 62, 62,
          82),
    y = c(50,
          15, 38, 62, 85,
          35, 65,
          20, 50, 80,
          50),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 4-3-1-2
# ------------------------------------------------------------

sdg_4312 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Terzino_Dx", "Difensore_Dx", "Difensore_Sx", "Terzino_Sx",
             "Mezzala_Dx", "Mediano", "Mezzala_Sx",
             "Trequartista",
             "Attaccante_Dx", "Attaccante_Sx"),
    x = c(8,
          22, 22, 22, 22,
          48, 48, 48,
          65,
          82, 82),
    y = c(50,
          15, 38, 62, 85,
          20, 50, 80,
          50,
          35, 65),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 4-3-2-1
# ------------------------------------------------------------

sdg_4321 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Terzino_Dx", "Difensore_Dx", "Difensore_Sx", "Terzino_Sx",
             "Mezzala_Dx", "Mediano", "Mezzala_Sx",
             "Trequartista_Dx", "Trequartista_Sx",
             "Centravanti"),
    x = c(8,
          22, 22, 22, 22,
          48, 48, 48,
          65, 65,
          82),
    y = c(50,
          15, 38, 62, 85,
          20, 50, 80,
          35, 65,
          50),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 5-3-2
# ------------------------------------------------------------

sdg_532 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Esterno_Dx", "Difensore_Dx", "Difensore_Cx", "Difensore_Sx", "Esterno_Sx",
             "Mezzala_Dx", "Mediano", "Mezzala_Sx",
             "Attaccante_Dx", "Attaccante_Sx"),
    x = c(8,
          22, 22, 22, 22, 22,
          50, 50, 50,
          82, 82),
    y = c(50,
          10, 28, 50, 72, 90,
          20, 50, 80,
          35, 65),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 5-4-1
# ------------------------------------------------------------

sdg_541 <- function() {
  # Centrocampo a 4 piatto
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Esterno_Dx", "Difensore_Dx", "Difensore_Cx", "Difensore_Sx", "Esterno_Sx",
             "Esterno_Cx_Dx", "Mediano_Dx", "Mediano_Sx", "Esterno_Cx_Sx",
             "Centravanti"),
    x = c(8,
          22, 22, 22, 22, 22,
          50, 50, 50, 50,
          82),
    y = c(50,
          10, 28, 50, 72, 90,
          10, 35, 65, 90,
          50),
    stringsAsFactors = FALSE
  )
}

sdg_541_s <- function() {
  # Variante sfalsata: 2 mediani bassi + 2 mezzali alte
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Esterno_Dx", "Difensore_Dx", "Difensore_Cx", "Difensore_Sx", "Esterno_Sx",
             "Mediano_Dx", "Mediano_Sx",
             "Mezzala_Dx", "Mezzala_Sx",
             "Centravanti"),
    x = c(8,
          22, 22, 22, 22, 22,
          44, 44,
          58, 58,
          82),
    y = c(50,
          10, 28, 50, 72, 90,
          35, 65,
          20, 80,
          50),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 2-3-2-3
# ------------------------------------------------------------

sdg_2323 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Sx",
             "Mediano_Dx", "Mediano_Cx", "Mediano_Sx",
             "Mezzala_Dx", "Mezzala_Sx",
             "Ala_Dx", "Centravanti", "Ala_Sx"),
    x = c(8,
          22, 22,
          42, 42, 42,
          58, 58,
          82, 82, 82),
    y = c(50,
          35, 65,
          20, 50, 80,
          35, 65,
          20, 50, 80),
    stringsAsFactors = FALSE
  )
}


# ------------------------------------------------------------
# 3-2-2-3
# ------------------------------------------------------------

sdg_3223 <- function() {
  data.frame(
    player_id = 1:11,
    name = c("Portiere",
             "Difensore_Dx", "Difensore_Cx", "Difensore_Sx",
             "Mediano_Dx", "Mediano_Sx",
             "Mezzala_Dx", "Mezzala_Sx",
             "Ala_Dx", "Centravanti", "Ala_Sx"),
    x = c(8,
          22, 22, 22,
          42, 42,
          58, 58,
          82, 82, 82),
    y = c(50,
          20, 50, 80,
          35, 65,
          35, 65,
          20, 50, 80),
    stringsAsFactors = FALSE
  )
}
