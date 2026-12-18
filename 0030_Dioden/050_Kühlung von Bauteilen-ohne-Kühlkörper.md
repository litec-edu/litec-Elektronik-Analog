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

# Kühlung von Bauteilen ohne Kühlkörper

In Datenblättern von elektronischen Bauteilen findet man einen so genannten **Thermal Resistance Junction-to-Ambient**-Wert (Thermischer Widerstand zwischen pn-Übergang und Umgebung), der $R_{\theta,JA}$ oder $R_{th,JA}$ heißt, und dessen Einheitin °C/W oder K/W angegeben wird.

1. Junction ist der pn-Übergang der Diode, und damit der heißeste Punkt der Diode (hier wird die Verlustleistung produziert).
1. Ambient ist die Umbgebung und die "Ambient-Temperature" ist die Umgebungstemperatur.
1. Bei Temperatur-Unterschieden, ist es egal, ob die Einheit °C oder K ist, nur bei Temepratur-Werten ist eine Umrechnung von °C in K notwendig (273,15 K entspricht 0 °C).

Die Temperaturdifferenz zwischen pn-Übergang und Umgebung kann man berechnen mit der Formel:

$$\Delta T_{JA} = R_{\theta,JA} \cdot P_{verlust}$$

Der Thermische Widerstand $R_{\theta,JA}$ hängt von der Kühlung und damit oft von der Art der Montage des Bauteils ab. Siehe z.B. [Datenblatt der 1N4001](https://www.onsemi.com/download/data-sheet/pdf/1n4001-d.pdf)

# Übungsaufgabe

Aus dem Datenblatt der Diode 1N4001:

- Die maximal erlaubte Junction-Temperatur beträgt $T_{J,max} = 150 ^\circ C$.
- Die Vorwärtsspannung beträgt $U_F = 1V$ und wird als konstant angenommen.
- Der Thermische Widerstand zwischen pn-Übergang und Umgebung beträgt $R_{\theta,JA} = 52 ^\circ C/W$.

Die Umgebungstemperatur der Platine sei $T_A = 30 ^\circ C$ (In einem Gehäuse sind elektronische Baugruppen heißer als die Luft-Temperatur außerhalb des Gehäuses).

1. Wie groß ist der maximal erlaubte Vorwärtsstrom $I_{F,max}$, wenn die Diode in Vorwärtsrichtung betrieben wird und die maximale Junction-Temperatur nicht überschritten werden soll?

1. Um welchen Betrag verkleinert sich die Vorwärtsspannung $U_F$ der Diode, wenn die Junction-Temperatur von 30°C auf 150°C steigt?
