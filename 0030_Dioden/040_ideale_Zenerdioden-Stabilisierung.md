---
author: Wolfgang Zukrigl
date: 03.09.2026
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

# Zenerdioden-Stabilisierung - idealisiert betrachtet

## Einführung - Zweck der Schaltung

Die folgende Schaltung mit dem Namen "**Zenerdioden-Stabilisierung**" wird verwendet, um aus einer schwankenden Eingangsspannung $U_{ein}$ an einer Last eine niedrigere, aber konstante Ausgangsspannung $U_{aus}$ bereitzustellen - auch, wenn sich die Eingangsspannung und/oder die Last $R_L$ ändern. Die Zenerdiode wird dabei im Durchbruch betrieben, wodurch sie eine konstante Spannung $U_Z = U_{aus}$ bereitstellt.

## Aufgabenstellung Teil 1 - sich ändernde Eingangsspannung

Die (anzulegende) Eingangsspannung $U_{ein}$ in der folgenden Schaltung schwankt zwichen 9V und 12V, die Last $R_L$ bleibt aber vorerst konstant auf 1kOhm. Die Zenerdiode hat eine Zenerspannung von $U_Z = 5,6 V$.

![](Bilder/220_Zenerdiodenstabilisierung.svg)

1. Berechnen Sie für den mittleren Eingangsspannungswert $U_{ein} = 10,5 V$ alle Ströme und Spannungen in der Schaltung.

1. Schwankende Eingangsspannung: Welche Ströme und Spannungen ändern sich, wenn sich die Eingangsspannung ausgehend von 10,5V etwas größer oder etwas kleiner wird? Welche Ströme und Spannungen bleiben konstant?

1. Berechnen Sie den Zenerdiodenstrom $I_Z$ in Abhängigkeit der Eingangsspannung $U_{ein}$ (für den Bereich 9V bis 12V).

1. Wie klein darf die Eingangsspannung gemacht werden, bevor die Zenerdiode nicht mehr im Durchbruch arbeitet (und die Schaltung nicht mehr ihren Zweck erfüllt)?

## Aufgabenstellung Teil 2 - sich ändernde Belastung

Die Eingangsspannung bleibt ab nun konstant auf 10,5V, aber die Belastung der Schaltung wird verändert, indem der Lastwiderstand $R_L$ verändert wird.

1. Welche Ströme und Spannungen werden kleiner, welche größer, und welche bleiben konstant, wenn die Belastung verdoppelt wird, indem der Lastwiderstand halbiert wird? 

1. Wieso bedeutet eine Halbierung von $R_L$ eine Verdopplung der Belastung?

1. Berechnen Sie den Zenerdiodenstrom $I_Z$ in Abhängigkeit der Belastung. Verwenden Sie als Maß für die Last aber nicht den Wert von $R_L$ sindern den Laststrom $I_L$. Zeichnen Sie ein Diagramm mit dem Zenerdiodenstrom $I_Z$ in Abhängigkeit des Laststroms $I_L$.

1. Welcher maximale Laststrom $I_{L,max}$ kann fließen, bevor die Zenerdiode nicht mehr im Durchbruch arbeitet (und die Schaltung nicht mehr ihren Zweck erfüllt)?
