
# Analisi delle reti di passaggi nel calcio (Passing Network Analysis)

## Panoramica del progetto

Questo progetto esplora le reti di passaggi nel calcio professionistico attraverso un'analisi data-driven della partita di UEFA Champions League tra Napoli e Manchester City.

L'analisi mira a indagare le connessioni di passaggio, il coinvolgimento dei singoli giocatori e le strutture di circolazione della palla delle squadre tramite la visualizzazione delle reti (network visualization).

## Obiettivi

- Identificare le principali linee di passaggio tra i giocatori.
- Valutare il coinvolgimento individuale nelle sequenze di passaggi.
- Esplorare la struttura di circolazione della palla della squadra.
- Individuare i giocatori più influenti all'interno della rete di passaggi.
- Supportare l'interpretazione tattica attraverso la data visualization.

## Fonte dei dati

- **Fonte:** UEFA – Official Passing Distribution
- **Competizione:** UEFA Champions League
- **Partita:** Napoli vs Manchester City
- **Data:** 24 novembre 2026
- **Risultato finale:** 2–2

## Metodologia

L'analisi è stata realizzata in **R** e si è articolata nelle seguenti fasi:

1. Raccolta e pre-elaborazione dei dati (preprocessing).
2. Costruzione della matrice dei passaggi tra giocatori.
3. Calcolo del coinvolgimento individuale nei passaggi.
4. Costruzione di una rete di passaggi direzionata e pesata.
5. Visualizzazione della rete utilizzando il modulo nominale della squadra.
6. Interpretazione dei pattern di passaggio e delle connessioni tra giocatori.

### Struttura della rete

| Componente | Descrizione |
|---|---|
| Nodi | Giocatori inclusi nell'XI titolare |
| Dimensione dei nodi | Totale dei passaggi effettuati e ricevuti all'interno della rete |
| Archi (Edges) | Connessioni di passaggio tra i giocatori |
| Direzione degli archi | Direzione dei passaggi |
| Peso degli archi | Numero di passaggi scambiati tra i giocatori |
| Posizione dei nodi | Posizione nominale all'interno del modulo della squadra |

## Strumenti e tecnologie

- R
- RStudio
- Data preprocessing
- Exploratory Data Analysis (EDA)
- Network Analysis
- Data Visualization

## Autore

**Alberto Marchi**

Football Data Analyst & Certified Football Match Analyst
