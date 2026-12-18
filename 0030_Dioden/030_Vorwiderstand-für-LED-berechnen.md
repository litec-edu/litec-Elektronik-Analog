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

# Übungsaufgabe: Vorwiderstand für LED berechnen

Eine LED wird über einen Vorwiderstand an eine 5V-Versorgungsspannungsquelle angeschlossen:

![](Bilder/210_Übungsaufgabe_LED-Vorwiderstand.svg)

1. Suchen Sie im Internet nach einem Datenblatt für eine handelsübliche rote 5mm-LED (Verwenden Sie z.B. folgende Suchbegriffe: "Datasheet LED 5mm Vishay" - Vishay ist ein bekannter Hersteller von LEDs).

1. Suchen Sie die typische Vorwärtsspannung $U_F$ bei 20mA sowie bei 10mA Vorwärtsstrom.

1. Berechnen Sie jeweils den Vorwiderstand $R_V$ für die LED, wenn diese mit 10mA bzw. mit 20mA betrieben werden soll.

1. Bauen Sie die Schaltung am Steckbrett auf (Verwenden Sie das Power Supply Module aus dem Arduino Starter Kit, um die Versorgungsspannung von 5V zu erzeugen). Verwenden Sie jenen Widerstand aus dem Starter-Kit, das dem berechneten Wert für 10mA am nächsten kommt.

1. Tauschen Sie nun den Widerstand gegen einen genau doppelt so großen Widerstand aus (Wie erreichen Sie das, wenn Sie keinen Widerstand mit diesem Wert haben?). Wie verändert sich die Helligkeit der LED? 

1. Berechnen Sie näherungsweise den Strom durch die LED bei diesem Widerstand.

1. Recherche mit KI: Erwartungsgemäß sollte sich die Helligkeit der LED wegen dem halben Strom auch um die Hälfte verringern. Warum scheint die LED aber trotzdem noch relativ hell zu leuchten?
