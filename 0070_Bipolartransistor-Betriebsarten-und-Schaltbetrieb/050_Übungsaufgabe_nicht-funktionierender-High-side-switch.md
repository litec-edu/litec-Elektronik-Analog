---
author: Wolfgang Zukrigl
date: 12.12.2026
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

# Übungsaufgabe - Nicht funktionierender High-Side-Switch

Eine Elektronik-Anfängerin hat folgende Schaltung entworfen um eine 230VAC-Last mit einem Mikrocontroller ein- bzw. auszuschalten:

![](Bilder/130_Übungsaufgabe-nicht-funktionierender-High-Side-Switch.svg)

**Erläuterung der beabsichtigten Funktionsweise:**

1. Es gibt **drei unterschiedliche Versorgungsspannungen**: 230 VAC-Netzspannung, 5 VDC für den Mikrocontroller, 12 VDC für die Relais-Spule.
1. Da das Relais mit 12V angesteuert werden muss, und eine Relaisspule mehr Strom benötigt, als ein Mikrocontroller-Pin liefern kann, wird ein Schalttransistor zwischengeschaltet (pnp-Transistor, High-Side-Switch).
1. Ein Mikrcontroller-GPIO-Ausgang hat ebenfalls zwei interne Schalt-Transistoren (MOSFETs, im Bild als einfache Schaltkontakte dargestellt). 

   - Wird ein High-Pegel ausgegeben, so ist der rot eingezeichnete p-Kanal-MOSFET eingeschaltet und der GPIO-Pin ist mit 5V verbunden, wodurch $U_{ein}$ gleich 5 V wird.
   - Wird ein Low-Pegel ausgegeben, so ist der blau eingzeichnete n-Kanal-MOSFET eingeschaltet und der GPIO-Pin ist mit GND verbunden, wodurch $U_{ein}$ gleich 0V wird.
   - Es sind nie beide MOSFETs gleichzeitig eingeschaltet (das wäre ein Kurzschluss über die beiden Transistoren). Aber es ist immer einer der beiden eingeschaltet.

1. Das Ausgeben eines Low-Pegels soll den externen pnp-Schalttransistor einschalten. Der BD140 hat eine **Stromverstärkung von 40** und soll mit einem Übersteuerungsfaktor von 1,5 betrieben werden. (Für ü=5 würde der Mikrocontroller nicht genügend Basisstrom aufnehmen können).

1. Das Ausgeben eines High-Pegels soll den pnp-Transistor abschalten (Sperrbetrieb).

1. Relais und Freilaufdiode:

   - Ein Relais ist eigentlich eine **ohmsch-induktive Last** und jeder Schaltvorgang verursacht einen Ausgleichsvorgang. 
   - Ohne Freilaufdiode würde die Spule den Schalttransistor beim Abschalten zerstören. 
   - Eine Freilaufdiode ist eine in Sperrrichtung gepolte, parallel zur Last geschaltete Diode und verhindert die Zerstörung des Schalttransistors.
   - Für Gleichstrom-Betrachtung gilt: Einerseits ist die Freilaufdiode in Sperrichtung gepolt und es fließt daher kein Strom über sie. Andererseits wirkt nur der ohmsche Teil der Last, aber nicht der indukive. Die Relaisspule kann für die Berchnung einfach als ohmscher Widerstand angesetzt werden, mit:

   $$ R_L = \frac{12\,\text{V}}{0,5\,\text{A}} = 24\,\Omega $$

## Eingeschaltete Last

Dimensionieren Sie für die Ausgabe eines Low-Pegels den Basisvorwiderstand $R_B$ so, dass sich der gewünschte Übersteuerungsfaktor von 1,5 ergibt.

## Ausgeschaltete Last

Bei Ausgabe eines High-Pegels soll die Last ausgeschaltet sein (kein Spulestrom, Sperrbetrieb des pnp-Transistors).

Berechnen Sie für diesen Fall alle Ströme und Spannungen oder Potenziale in der Schaltung.

# Korrektur der Schaltung

Korrigieren Sie die Schaltung, so dass sie nun wirklich funktioniert. 

*Hinweise:*

- Der pnp-Transistor (High-Side-Switch) soll beibehalten werden. 
- Sie benötigen einen weiteren Transistor mit Basis-Vorwiderstand. 
- Außerdem muss der Programm-Code leicht abgeändert werden.
