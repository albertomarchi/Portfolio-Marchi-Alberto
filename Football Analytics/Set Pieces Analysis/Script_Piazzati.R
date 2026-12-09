library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(scales)
library(writexl)
library(ggimage)

Tipologia_Assist <- read_excel(
  "Dati Progetto Passaggi.xlsx",
  sheet = "Tipologia Assist"
)

Tipologia_Passaggio <- read_excel(
  "Dati Progetto Passaggi.xlsx",
  sheet = "tipologia passaggio"
)

xG <- read_excel(
  "Dati Progetto Passaggi.xlsx",
  sheet = "xG"
)

Tipologia_goal <- read_excel(
  "Dati Progetto Passaggi.xlsx",
  sheet = "Tipologia goal"
)

dati_finali <- Tipologia_goal %>%
  left_join(Tipologia_Passaggio, by = "Squadra") %>%
  left_join(Tipologia_Assist, by = "Squadra") %>%
  left_join(xG, by = "Squadra")


write_xlsx(
  dati_finali,
  "dati_passaggi_finale.xlsx"
)


names(dati_finali)
head(dati_finali)
str(dati_finali)


dati_finali <- dati_finali %>%
  mutate(
    xG = as.numeric(xG),
    xGDiff = as.numeric(xGDiff),
    `xG/Tiro` = as.numeric(`xG/Tiro`)
  )

dati_finali <- dati_finali %>%
  rename(
    Goals = `Goals*`
  )
    
# =========================
# VARIABILI DERIVATE
# =========================


dati_finali <- dati_finali %>%
  mutate(
    
    # Gol da gioco aperto
    gol_gioco_aperto = `Az. Man.` + Contropiede,
    
    # Quota dei gol segnati da piazzato
    quota_gol_piazzati = Piazzato / `Totale Goal`,
    
    # Assist da palla inattiva
    assist_piazzati =
      Ass.Corner +
      Ass.Punizioni +
      Ass.Rimesse,
    
    # Quota degli assist provenienti da piazzato
    quota_assist_piazzati =
      assist_piazzati / `Totale Assist`,
    
    # Quota gol da gioco aperto
    quota_gol_gioco_aperto =
      gol_gioco_aperto / `Totale Goal`
  )


# Controllo valori mancanti
colSums(is.na(dati_finali))

summary(dati_finali)

dati_finali <- dati_finali %>%
  mutate(
    logo = case_when(
      Squadra == "AC Milan" ~ "loghi/AC Milan.png",
      Squadra == "Atalanta" ~ "loghi/Atalanta BC.png",
      Squadra == "Bologna" ~ "loghi/Bologna FC 1909.png",
      Squadra == "Cagliari" ~ "loghi/Cagliari Calcio.png",
      Squadra == "Como" ~ "loghi/Como 1907.png",
      Squadra == "Cremonese" ~ "loghi/US Cremonese.png",
      Squadra == "Fiorentina" ~ "loghi/ACF Fiorentina.png",
      Squadra == "Genoa" ~ "loghi/Genoa CFC.png",
      Squadra == "Inter" ~ "loghi/Inter Milan.png",
      Squadra == "Juventus" ~ "loghi/Juventus FC.png",
      Squadra == "Lazio" ~ "loghi/SS Lazio.png",
      Squadra == "Lecce" ~ "loghi/US Lecce.png",
      Squadra == "Napoli" ~ "loghi/SSC Napoli.png",
      Squadra == "Parma Calcio 1913" ~ "loghi/Parma Calcio 1913.png",
      Squadra == "Pisa" ~ "loghi/Pisa Sporting Club.png",
      Squadra == "Roma" ~ "loghi/AS Roma.png",
      Squadra == "Sassuolo" ~ "loghi/US Sassuolo.png",
      Squadra == "Torino" ~ "loghi/Torino FC.png",
      Squadra == "Udinese" ~ "loghi/Udinese Calcio.png",
      Squadra == "Verona" ~ "loghi/Hellas Verona.png"
    )
  )

grafico_gol_piazzati <- dati_finali %>%
  arrange(quota_gol_piazzati) %>%
  mutate(
    Squadra = factor(Squadra, levels = Squadra),
    etichetta_pct = percent(quota_gol_piazzati, accuracy = 0.1)
  )

ggplot(grafico_gol_piazzati, aes(x = Squadra, y = quota_gol_piazzati)) +
  
  geom_col(
    width = 0.62,
    fill = "#5C728A"
  ) +
  
  geom_text(
    aes(
      y = quota_gol_piazzati + 0.008,
      label = etichetta_pct
    ),
    hjust = 0,
    size = 3.6,
    color = "#2F3B46"
  ) +
  
  geom_image(
    aes(
      y = -0.02,
      image = logo
    ),
    size = 0.035,
    asp = 1.2
  ) +
  
  coord_flip(clip = "off") +
  
  scale_y_continuous(
    labels = percent_format(accuracy = 1),
    limits = c(-0.04, max(grafico_gol_piazzati$quota_gol_piazzati) + 0.03),
    expand = c(0, 0)
  ) +
  
  labs(
    title = "Quanto contano i piazzati nei gol segnati?",
    subtitle = "Quota di gol da palla inattiva sul totale dei gol per squadra",
    x = NULL,
    y = "Quota di gol da piazzato"
  ) +
  
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#1F2A33",
      margin = margin(b = 6)
    ),
    plot.subtitle = element_text(
      size = 11,
      color = "#5B6770",
      margin = margin(b = 15)
    ),
    axis.title.x = element_text(
      size = 11,
      color = "#3E4A54",
      margin = margin(t = 10)
    ),
    axis.text.x = element_text(
      size = 10,
      color = "#56616A"
    ),
    axis.text.y = element_blank(),
    axis.ticks = element_blank(),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_line(
      color = "#D9DEE3",
      linewidth = 0.4
    ),
    plot.margin = margin(15, 35, 15, 70),
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA)
  )

grafico_assist_piazzati <- dati_finali %>%
  arrange(quota_assist_piazzati) %>%
  mutate(
    Squadra = factor(Squadra, levels = Squadra),
    etichetta_pct = percent(quota_assist_piazzati, accuracy = 0.1)
  )

ggsave("quota_gol_piazzati.png", width = 10, height = 8, dpi = 300)

ggplot(grafico_assist_piazzati, aes(x = Squadra, y = quota_assist_piazzati)) +
  
  geom_col(
    width = 0.62,
    fill = "#7A8F78"
  ) +
  
  geom_text(
    aes(
      y = quota_assist_piazzati + 0.008,
      label = etichetta_pct
    ),
    hjust = 0,
    size = 3.6,
    color = "#2F3B46"
  ) +
  
  geom_image(
    aes(
      y = -0.02,
      image = logo
    ),
    size = 0.035,
    asp = 1.2
  ) +
  
  coord_flip(clip = "off") +
  
  scale_y_continuous(
    labels = percent_format(accuracy = 1),
    limits = c(-0.04, max(grafico_assist_piazzati$quota_assist_piazzati) + 0.03),
    expand = c(0, 0)
  ) +
  
  labs(
    title = "Quanto contano i piazzati negli assist prodotti?",
    subtitle = "Quota di assist da palla inattiva sul totale degli assist per squadra",
    x = NULL,
    y = "Quota di assist da piazzato"
  ) +
  
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#1F2A33",
      margin = margin(b = 6)
    ),
    plot.subtitle = element_text(
      size = 11,
      color = "#5B6770",
      margin = margin(b = 15)
    ),
    axis.title.x = element_text(
      size = 11,
      color = "#3E4A54",
      margin = margin(t = 10)
    ),
    axis.text.x = element_text(
      size = 10,
      color = "#56616A"
    ),
    axis.text.y = element_blank(),
    axis.ticks = element_blank(),
    panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_line(
      color = "#D9DEE3",
      linewidth = 0.4
    ),
    plot.margin = margin(15, 35, 15, 70),
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA)
  )


ggsave("quota_assist_piazzati.png", width = 10, height = 8, dpi = 300)


Premier_League <- read_excel(
  "Dati campionati esteri.xlsx",
  sheet = "Premier League"
)

La_Liga <- read_excel(
  "Dati campionati esteri.xlsx",
  sheet = "La Liga"
)

Bundesliga <- read_excel(
  "Dati campionati esteri.xlsx",
  sheet = "Bundesliga"
)

Ligue_one  <- read_excel(
  "Dati campionati esteri.xlsx",
  sheet = "Ligue 1"
)


crea_quota_piazzati <- function(df, nome_campionato) {
  df %>%
    mutate(
      Campionato = nome_campionato,
      quota_gol_piazzati = Piazzato / `Totale Goal`
    )
}

serie_a_plot <- crea_quota_piazzati(dati_finali, "Serie A")
premier_plot <- crea_quota_piazzati(Premier_League, "Premier League")
laliga_plot <- crea_quota_piazzati(La_Liga, "LaLiga")
bundesliga_plot <- crea_quota_piazzati(Bundesliga, "Bundesliga")
ligue1_plot <- crea_quota_piazzati(Ligue_one, "Ligue 1")

dati_campionati <- bind_rows(
  serie_a_plot,
  premier_plot,
  laliga_plot,
  bundesliga_plot,
  ligue1_plot
)

dati_campionati %>%
  select(Campionato, Squadra, Piazzato, Goals, quota_gol_piazzati) %>%
  head()

dati_campionati <- dati_campionati %>%
  mutate(
    Campionato = factor(
      Campionato,
      levels = c("Serie A", "Premier League", "LaLiga", "Bundesliga", "Ligue 1")
    )
  )

ggplot(dati_campionati, aes(x = Campionato, y = quota_gol_piazzati)) +
  
  geom_boxplot(
    width = 0.6,
    fill = "#7A8F78",
    color = "#2F3B46",
    alpha = 0.85,
    outlier.color = "#2F3B46",
    outlier.size = 2
  ) +
  
  geom_jitter(
    width = 0.12,
    size = 2,
    alpha = 0.65,
    color = "#5C728A"
  ) +
  
  scale_y_continuous(
    labels = percent_format(accuracy = 1)
  ) +
  
  labs(
    title = "Quanto contano i gol da piazzato nei principali campionati europei?",
    subtitle = "Distribuzione della quota di gol da palla inattiva per squadra",
    x = NULL,
    y = "Quota di gol da piazzato"
  ) +
  
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(
      face = "bold",
      size = 16,
      color = "#1F2A33",
      margin = margin(b = 6)
    ),
    plot.subtitle = element_text(
      size = 11,
      color = "#5B6770",
      margin = margin(b = 15)
    ),
    axis.text.x = element_text(
      size = 11,
      color = "#3E4A54"
    ),
    axis.text.y = element_text(
      size = 10,
      color = "#56616A"
    ),
    axis.title.y = element_text(
      size = 11,
      color = "#3E4A54",
      margin = margin(r = 10)
    ),
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    panel.grid.major.y = element_line(
      color = "#D9DEE3",
      linewidth = 0.4
    ),
    plot.background = element_rect(fill = "white", color = NA),
    panel.background = element_rect(fill = "white", color = NA)
  )

riepilogo_campionati <- dati_campionati %>%
  group_by(Campionato) %>%
  summarise(
    media_quota = mean(quota_gol_piazzati, na.rm = TRUE),
    mediana_quota = median(quota_gol_piazzati, na.rm = TRUE),
    min_quota = min(quota_gol_piazzati, na.rm = TRUE),
    max_quota = max(quota_gol_piazzati, na.rm = TRUE),
    .groups = "drop"
  )

riepilogo_campionati


top3_piazzati <- dati_campionati %>%
  group_by(Campionato) %>%
  slice_max(
    order_by = quota_gol_piazzati,
    n = 3,
    with_ties = FALSE
  ) %>%
  arrange(Campionato, desc(quota_gol_piazzati)) %>%
  mutate(
    quota_pct = scales::percent(
      quota_gol_piazzati,
      accuracy = 0.1
    )
  ) %>%
  select(
    Campionato,
    Squadra,
    Piazzato,
    `Totale Goal`,
    quota_pct
  )

top3_piazzati
