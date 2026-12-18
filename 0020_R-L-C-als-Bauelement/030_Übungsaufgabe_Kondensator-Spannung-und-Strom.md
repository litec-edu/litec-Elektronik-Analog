---
#title: ""
author: Wolfgang Zukrigl
date: 20.08.2026
# Für Markdown-Preview-Encnced - Pandoc-Export
colorlinks: true
#toc: true
#toc-depth: 2
lang: de
papersize: A4
fontsize: 12pt
geometry: 
- left=3cm
- right=3cm
- top=2cm
- bottom=2cm
---

# Übungsaufgabe Spannung und Strom beim Kondensator

Gegeben ist die folgende Schaltung:

![](Bilder/300_RC-aufladen.svg)

Der Kondensator ist zunächst ungeladen ($u_C=0$). Dann wird zum Zeitpunkt $t=0$ der Schalter geschlossen.

## Tipps für die Berechnung

1. Die Spannung am Kondenstator kann sich nicht sprungartig ändern!
1. Die Spannung am Kondensator ändert sich nur "langsam". Das bedeutet in diesem konkreten Fall, dass sie sich während 100µs nur um so wenig ändert, dass für eine solche Zeitspanne die anderen Ströme und Spannungen in der Schaltung als (fast) konstant angesehen werden können.
1. Für jeweils eine kurze Zeitspanne von bis zu 100µs können Sie den Kondensator durch eine Spannungsquelle mit der momentanen Kondensator-Spannung $u_C$ am Beginn der Zeitspanne ersetzen.
1. Berechnen Sie dann mit dem durch eine Spannungsquelle erstzten Kondensator alle Ströme und Spannungen in der Schaltung für diese kurze 100µs-Zeitspanne.
1. Sie benötigten die Formel für die Spannungsänderung am Kondensator aus dem Skriptum, um die **Änderung** der Kondensatorspannung $\Delta u_C$ für diese kurze Zeitspanne $\Delta t = 100 \mu s$ zu berechnen.
1. Mit der Spannungsänderung $\Delta u_C$ und der Spannung $u_C$ am Anfang der Zeitspanne können Sie dann die Kondensatorspannung am Ende der Zeitspanne berechnen.

## Aufgabe - Teil 1

Zum Zeitpunkt $t=0$ ist $u_C=0$ und der Schalter wird geschlossen.

1. Welcher Strom $i_C(t=0^+)$ fließt in diesem Moment (unmittelbar nach dem Schließen des Schalters)
1. Welche Spannungsänderung $\Delta u_C$ tritt durch diesen Kondensator-Ladestrom in den der Zeitspanne zwischen $t=0$ unnd $t=100 \mu s$ auf?
1. Welche Spannung hat der Kondensator zum Zeitpunkt $t=100 \mu s$?

## Aufgabe - Teil 2

Zum Zeitpunkt $t=100 \mu s$ ist $u_C$ bereits größer als 0 und der Schalter bleibt weiterhin geschlossen.

1. Welcher Strom $i_C(t=100 \mu s)$ fließt in diesem Moment?
1. Berechnen Sie nach dem gleichen System wie vorher die Spannungsänderung $\Delta u_C$ in der Zeitspanne zwischen $t=100 \mu s$ und $t=200 \mu s$, sowie die Spannung $u_C$ zum Zeitpunkt $t=200 \mu s$.

## Aufgabe - Teil 3

Diese Berechnung könnten man nun weiterführen für das nächste Zeitintervall von $t=200 \mu s$ bis $t=300 \mu s$, dann das nächste von $t=300 \mu s$ bis $t=400 \mu s$ und so weiter.

Überlegen Sie nur grob (ohne Berechnung) wie sich die Kondensatorspannung $u_C$ in den nächsten 100µs-Zeitintervallen weiterentwickeln wird.

## Aufgabe - Teil 4

Eine genaue Berechnung ergibt, dass bei $t = 6.931 ms$ der Kondensator auf eine Spannung von $u_C(t=6.931 ms) = 2.5 V$ aufgeladen ist. Welchen Wert hat die Kondensatorspannung wiederum 100 µs später, also zum Zeitpunkt $t=7.031 ms$?

## Aufgabe - Teil 5

Nach sehr langer Zeit (für den Praktiker nach $5 \cdot \tau = 5 \cdot 1 k\Omega \cdot 10 \mu F = 50 ms$ ) ist der Kondensator vollständig aufgeladen. Die Spannung am Kondensator beträgt dann $u_C(t \to \infty) = 5 V$.

1. Berechnen Sie den Strom $i_C(t \to \infty)$, der in diesem Moment durch den Kondensator fließt.

1. Was bedeutet dieser Strom für die weitere Änderung der Kondensatorspannung?
