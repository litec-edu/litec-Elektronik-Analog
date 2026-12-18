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

# Übungsaufgabe - pnp-Transistor - Betriebsarten

In der folgenden Schaltung werden die Betriebsarten nun durchlaufen, indem der Wert des Basis-Widerstands, der in der Schaltung mit 150 kOhm angegeben ist, verändert wird:

![](Bilder/090_Übungsaufgabe_pnp-Transistor-Betriebsarten.svg)

Transistor-Stromverstärkung: 344 (jener Wert, den LTspice für das BC557B-Modell verwendet, Stand 2026).

## Sperrbetrieb

Wie können Sie erreichen, dass der Transistor im Sperrbetrieb ist? Welchen Wert muss $R_B$ dazu annehmen?

Berechnen Sie alle Ströme, Spannungen und Potenziale für diesen Wert von $R_B$.

## Aktiver Betrieb

Stellt sich aktiver Betrieb eher bei großen Werten für $R_B$ ein, oder eher bei kleineren Werten von $R_B$?

Gehen Sie vom aktiven Betrieb aus, berechnen Sie alle Ströme, Spannungen und Potenziale in Abhängigkeit von $R_B$. Der Wert von $R_B$ ist bekannt, aber variabel.

Überprüfen Sie alle Voraussetzungen für den aktiven Betrieb. In welchem $R_B$-Bereich liegt tatsächlich aktiver Betrieb vor?

## Sättigungsbetrieb

Gehen Sie vom Sättigungsbetrieb aus, und berechnen Sie wieder alle Ströme, Spannungen und Potenziale in Abhängigkeit von $R_B$. Überprüfen Sie die Voraussetzungen für den Sättigungsbetrieb und geben Sie den Wertebereich für $R_B$ an, in dem tatsächlich Sättigungsbetrieb vorliegt.

## Zerstörung verhindern

Wenn man $R_B$ auf null Ohm einstellen würde, würde die Emitter-Basis-Diode zerstört werden. Welchen minimalen Wert von $R_B$ darf man einstellen, damit der Basis-Strom unter 100 mA bleibt?

Wie würden Sie das in einer konkreten Messschaltung umsetzen? $R_B$ muss einstellbar gemacht werden, aber ein gewisser Minimalwert von $R_B$ muss gewährleistet bleiben.
