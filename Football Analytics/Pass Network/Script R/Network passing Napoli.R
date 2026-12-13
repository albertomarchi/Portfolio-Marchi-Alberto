library(ggplot2)
library(ggsoccer)
library(dplyr)

source("sdg_moduli.R")
source("import_UEFA_nap_city.R")

# ============================================================
# ASSEGNAZIONE DEI GIOCATORI AL MODULO - NAPOLI
# ============================================================

players_napoli_plot <- sdg_433()

# Assegnazione dei numeri di maglia
players_napoli_plot$maglia <- c(
  32, 37, 31, 13, 17, 11, 6, 8, 21, 19, 70
)

# Conservazione dei ruoli originali
players_napoli_plot <- players_napoli_plot %>%
  rename(ruolo = name)

# Associazione dei nomi e delle statistiche
players_napoli_plot <- players_napoli_plot %>%
  left_join(stats_napoli, by = "maglia")

View(players_napoli_plot)

# ============================================================
# ASSOCIAZIONE DELLE COORDINATE AI PASSAGGI - NAPOLI
# ============================================================

passes_napoli_plot <- passes_napoli %>%
  
  # Coordinate del mittente
  left_join(
    players_napoli_plot %>%
      select(maglia, x, y) %>%
      rename(from = maglia, x_from = x, y_from = y),
    by = "from"
  ) %>%
  
  # Coordinate del destinatario
  left_join(
    players_napoli_plot %>%
      select(maglia, x, y) %>%
      rename(to = maglia, x_to = x, y_to = y),
    by = "to"
  )

View(passes_napoli_plot)

# ============================================================
# CONTROLLO DEI DATI - NAPOLI
# ============================================================

# Numero di giocatori
nrow(players_napoli_plot)

# Verifica valori mancanti
anyNA(players_napoli_plot)
anyNA(passes_napoli_plot)

# Verifica conservazione del numero di passaggi
sum(passes_napoli_plot$n) == sum(passes_napoli$n)

# ============================================================
# CREAZIONE PASSING NETWORK - NAPOLI
# ============================================================

grafico_napoli <- ggplot() +
  
  # Disegno del campo
  annotate_pitch(
    colour = "#536C83",
    fill = NA,
    linewidth = 0.55
  ) +
  
  # Connessioni tra giocatori
  geom_segment(
    data = passes_napoli_plot,
    aes(
      x = x_from,
      y = y_from,
      xend = x_to,
      yend = y_to,
      linewidth = n,
      alpha = n
    ),
    colour = "#91D9F5",
    lineend = "round",
    arrow = grid::arrow(
      length = grid::unit(0.15, "cm"),
      type = "closed"
    )
  ) +
  
  # Spessore delle connessioni
  scale_linewidth(
    range = c(0.3, 2.8),
    name = "Completed passes"
  ) +
  
  # Trasparenza proporzionale ai passaggi
  scale_alpha(
    range = c(0.10, 0.85),
    guide = "none"
  ) +
  
  # Nodi dei giocatori
  geom_point(
    data = players_napoli_plot,
    aes(x = x, y = y, size = vol),
    colour = "#F1F5F9",
    fill = "#12A0D7",
    shape = 21,
    stroke = 0.9
  ) +
  
  # Dimensione dei nodi
  scale_size(
    range = c(6, 15),
    name = "Passing volume"
  ) +
  
  # Numeri di maglia
  geom_text(
    data = players_napoli_plot,
    aes(x = x, y = y, label = maglia),
    colour = "white",
    size = 3.5,
    fontface = "bold"
  ) +
  
  # Nomi dei giocatori
  geom_text(
    data = players_napoli_plot,
    aes(x = x, y = y, label = name),
    colour = "#F1F5F9",
    size = 3.2,
    nudge_y = -6,
    fontface = "bold"
  ) +
  
  # Titoli
  labs(
    title = "SSC NAPOLI",
    subtitle = paste0(
      "PASSING NETWORK  |  Manchester City 2–2 Napoli\n",
      "UEFA Champions League • Matchday 5 • 24 November 2026"
    ),
    caption = paste0(
      "Source: UEFA Passing Distribution\n",
      "Starting XI only | Full match | Theoretical positions"
    )
  ) +
  
  # Proporzioni del campo
  coord_fixed(
    ratio = 68 / 105,
    xlim = c(0, 100),
    ylim = c(0, 100),
    clip = "off"
  ) +
  
  theme_void(base_family = "sans") +
  
  # Personalizzazione grafica
  theme(
    plot.background = element_rect(
      fill = "#0B1628", colour = NA
    ),
    
    panel.background = element_rect(
      fill = "#0B1628", colour = NA
    ),
    
    plot.title = element_text(
      colour = "#12A0D7",
      size = 30,
      face = "bold",
      margin = margin(b = 8)
    ),
    
    plot.subtitle = element_text(
      colour = "#F1F5F9",
      size = 12,
      lineheight = 1.5,
      margin = margin(b = 20)
    ),
    
    plot.caption = element_text(
      colour = "#94A3B8",
      size = 9,
      hjust = 0,
      lineheight = 1.4,
      margin = margin(t = 15)
    ),
    
    legend.position = "bottom",
    legend.direction = "horizontal",
    legend.box = "horizontal",
    
    legend.background = element_rect(
      fill = "#0B1628", colour = NA
    ),
    
    legend.key = element_rect(
      fill = "#0B1628", colour = NA
    ),
    
    legend.title = element_text(
      colour = "#F1F5F9",
      size = 10,
      face = "bold"
    ),
    
    legend.text = element_text(
      colour = "#94A3B8",
      size = 9
    ),
    
    legend.spacing.x = grid::unit(0.4, "cm"),
    
    plot.margin = margin(25, 30, 20, 30)
  )

print(grafico_napoli)

ggsave(
  filename = "passing_network_napoli.png",
  plot = grafico_napoli,
  width = 14,
  height = 9,
  dpi = 800,
  bg = "#0B1628"
)
