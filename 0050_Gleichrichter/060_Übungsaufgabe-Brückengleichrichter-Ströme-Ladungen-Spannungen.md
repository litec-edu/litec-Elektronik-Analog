---
author: Wolfgang Zukrigl
date: 02.09.2026
# Für Markdown-Preview-Encnced - Pandoc-Export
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

# Übungsaufgabe - Brückengleichrichter - Ströme und Ladungen

## Überblick verschaffen

Arbeiten Sie noch einmal alle Zusammenhänge zwischen den verschiedenen Größen (Ströme, Ladungen, später auch Spannungen) aus dem Kapitel "Analyse der Stromverläufe und Ladung des Glättungskondensators" im Skriptum heraus:

- Geben Sie diese Zusammenhänge, wenn möglich, als mathematische Gleichung an.
- Wenn das nicht möglich ist, dann geben Sie den Zusammenhang in ganz kurzen Stichworten an.

## Aufgabe Teil 1: Stromverläufe

Der von einem Brückengleichrichter an die Parallelschaltung aus Glättungskondensator und Last zugeführte Strom $i_{zu}(t)$ wird durch den einfachst denkbaren Verlauf angenähert. Wenn entweder D1 und D4 oder D2 und D3 leiten, ist $i_{zu}(t)$ ein rechteckförmiger Stromimpuls:

![](Bilder/170_zufließender-Strom-Rechteck.svg){width=74%}

Der Laststrom ist konstant und beträgt $I_L = 500\,\text{mA}$. Der Glättungskondensator hat die Kapazität $C = 1000\,\mu\text{F}$.

1. Auf welchem Wert muss sich der Maximalwert $I_{zu,max}$ einstellen, damit sich ein stationärer Zustand bzw. periodische Signale ergeben? 
1. Beschriften Sie die vertikale Achse im Diagramm mit konkreten Werten.
1. Zeichnen Sie nun im Diagramm oben die Kurvenverläufe für den Laststrom $i_L(t)$ sowie für den Kondensator-Strom $i_C(t)$ ein.
1. Zeichnen Sie auch den Kurvenverlauf für den Strom $i_{ein}(t)$ ein.
1. Berechnen Sie die Ladungen $\Delta Q_{zu}$ und $\Delta Q_L$, die die Ströme $i_{zu}(t)$ und $i_L(t)$ während einer Periode (10ms) transportieren.
1. Berechnen Sie die während der Ladephase dem Kondensator zugeführte Ladung und die während der Entladephase dem Kondensator entnommene Ladung.

## Aufgabe Teil 2: Ausgangsspannung

Zu Beginn der Ladephase bei $t = 2\,\text{ms}$ ist die Ausgangsspannung $u_{aus}(t) = 10\,\text{V}$. Ermitteln Sie den weiteren Verlauf der Ausgangsspannung.

*Lösungshinweis:* Da in den Kondensator während der jeweiligen Zeitabschnitte nur konstante Ströme fließen, steigt oder sinkt die Kondensator-Spannung linear. Sie müssen daher die Spannung am Ende der Ladephase $t = 4\,\text{ms}$ und zur Kontrolle am Beginn der nächsten Ladephase $t = 12\,\text{ms}$ berechnen, und können so den gesamten Zeitverlauf zeichnen.
