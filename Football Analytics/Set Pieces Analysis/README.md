
# Analisi dei calci piazzati della Serie A e campionati europei

## Descrizione del progetto

Il progetto analizza il contributo dei calci piazzati alla produzione offensiva delle squadre di calcio, utilizzando dati statistici della stagione 2025/26, raccolti da WhoScored.

L'analisi si concentra sulla Serie A, valutando l'incidenza delle palle inattive sul totale dei gol segnati e degli assist prodotti, per poi estendersi a un confronto tra i cinque principali campionati europei.

## Obiettivi

- Quantificare il contributo dei calci piazzati alla produzione offensiva.
- Individuare le squadre con la maggiore quota di gol e assist da palla inattiva.
- Confrontare la distribuzione della quota di gol da piazzato tra i principali campionati europei.

## Fonte dei dati

**Fonte:** [WhoScored](https://www.whoscored.com/)

**Unità di osservazione:** squadra.

**Campionati analizzati:**
- Serie A
- Premier League
- LaLiga
- Bundesliga
- Ligue 1

## Metodologia

L'elaborazione e l'analisi dei dati sono state realizzate in **R**, attraverso le seguenti fasi:

1. Importazione, pulizia e integrazione dei dataset.
2. Costruzione degli indicatori statistici.
3. Analisi descrittiva e confronto tra squadre e campionati.
4. Realizzazione delle visualizzazioni mediante `ggplot2` e `ggimage`.

### Indicatori utilizzati

| Indicatore | Definizione |
|---|---|
| Quota di gol da piazzato | Gol da piazzato / Gol totali |
| Quota di assist da piazzato | Assist da piazzato / Assist totali |
| Quota di gol da gioco aperto | (Gol da azione manovrata + Gol da contropiede) / Gol totali |

Gli assist da palla inattiva comprendono quelli derivanti da calci d'angolo, calci di punizione e rimesse laterali.

## Strumenti e tecnologie

**Linguaggio di programmazione:** R

**Ambiente di sviluppo:** RStudio

### Pacchetti utilizzati

- `readxl` – Importazione dei dati.
- `dplyr` – Manipolazione e integrazione dei dataset.
- `tidyr` – Organizzazione dei dati.
- `ggplot2` – Visualizzazione grafica.
- `ggimage` – Integrazione dei loghi delle squadre.
- `scales` – Formattazione delle scale e delle percentuali.
- `writexl` – Esportazione dei dati.

- ## Visualizzazioni

### 1. Quota di gol da calcio piazzato – Serie A

Confronto tra le squadre di Serie A sulla quota di gol segnati da palla inattiva rispetto al totale dei gol realizzati.

![Quota gol da piazzato](figures/quota_gol_piazzati.png)

### 2. Quota di assist da calcio piazzato – Serie A

Analisi dell'incidenza degli assist derivanti da calci d'angolo, punizioni e rimesse laterali sul totale degli assist prodotti.

![Quota assist da piazzato](figures/quota_assist_piazzati.png)

### 3. Confronto tra i principali campionati europei

Confronto della distribuzione della quota di gol da palla inattiva nei cinque principali campionati europei mediante boxplot.

![Confronto campionati](figures/boxplot%20campionati.png)
