---
author: Wolfgang Zukrigl
date: 10.12.2026
# Für Markdown-Preview-Enhanced - Pandoc-Export
colorlinks: true
toc: false
toc-depth: 2
lang: de
papersize: A4
fontsize: 12pt
geometry: 
- left=3cm
- right=3cm
- top=2cm
- bottom=2cm
---

# Übungsaufgabe - npn-Transistor - Betriebsarten

## Kurze Wiederholung zu Datenblättern

Wie heißen die drei wichtigen Bereiche in Datenblättern von elektronischen Bauteilen?

In welchem Bereich müssen Sie nachsehen, um die Stromverstärkung B herauszufinden, die in den Datenblättern "DC current gain" $h_{FE}$ heißt?

Suchen Sie im Datenblatt zum BC547B die Stromverstärkung B heraus. Was fällt Ihnen auf?

Verwenden Sie für die Stromverstärkung den Wert von 275, den auch das Simulationsmodell im Skriptum verwendet.

## Übungsaufgabe

Die im Skriptum gezeigte Simulation soll nun nachgerechnet werden.

![](Bilder/060_Übungsaufgabe_npn-Transistor-Betriebsarten.svg)

## Sperrbetrieb - Eingangsseite

Nehmen Sie Sperrbetrieb an, und berechnen Sie alle Spannungen, Ströme und Potenziale in der Schaltung (direkt in der Schaltung berechnen und einzeichnen!).

Dabei nehmen Sie die Eingangsspannung $U_{ein}$ als bekannt, aber variabel an.

Sehen Sie sich die Basis-Emitter-Spannung des Transistors genauer an. Für welchen Bereich der Eingangsspannung $U_{ein}$ sind die Voraussetzungen für den Sperrbetrieb erfüllt?

## Aktiver Betrieb

Zeichnen Sie die Schaltung erneut auf und berechnen Sie unter Annahme des aktiven Betriebs wieder alle Ströme, Spannungen und Potenziale in der Schaltung - in Abhängigkeit von der Variablen $U_ein$.

Berechnen Sie nun den Bereich von $U_ein$, in dem tatsächlich aktiver Betrieb vorliegt (Überprüfen Sie dazu alle Voraussetzungen laut Skriptum).

## Sättigungsbetrieb

Führen Sie die gleiche Berechnung nun für den Sättigungsbetrieb aus:

1. Schaltung neu aufzeichnen
1. Direkt in der Schaltung alle Ströme, Spannungen und Potenziale berechnen (in Abhängigkeit von der Variablen $U_ein$)
1. Voraussetzungen überprüfen und damit jenen Bereich von $U_ein$ berechnen, in dem tatsächlich Sättigungsbetrieb vorliegt.
