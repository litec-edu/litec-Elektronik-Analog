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

# Übungsaufgabe - npn-Transistor als Schalter

Bei der Firma KEBA wurden von den Elektronik-Entwicklern bei npn-Kleinsignal-Schalttransistoren ohne langes Überlegen zwei 10kOhm-Widerstände auf der Eingangsseite verwendet. Der zweite Widerstand ist in vielen Fällen nicht unbedingt erforderlich, verbessert aber ein paar Schaltungseigenschaften. Platzbedarf und Kosten für den zusätzlichen SMD-Widerstand sind nicht der Rede wert.

Als Last wird in diesem Beispiel eine LED mit **Durchlassspannung 1,8 V** in Serie mit einem Vorwiderstand verwendet. Der Transistor hat eine **Stromverstärkung von 200**. Der **LED-Strom soll 20 mA** betragen.

![](Bilder/120_Übungsaufgabe-npn-Transistor-als-Schalter.svg){width=12cm}

*Hinweis:* Früher waren Ausgänge von Digital-ICs und Mikrocontrollern nur mit maximal etwa 4 mA belastbar. An einem solchen Ausgang konnte keine LED mit 20 mA betrieben werden, was einen Schalttransistor notwendig machte. Heute würde man die LED direkt ohne Schalttransistor vom Mikrocontroller-Ausgang ansteuern lassen. Ein ATmega2560-Ausgang kann mit bis zu etwa 40 mA belastet werden.

## Teil 1 - Sperrbetrieb

1. Berechnen Sie **alle Potenziale oder Spannungen und alle Ströme** für den Fall, dass Sperrbetrieb vorliegt. Die Eingangsspannung ist bekannt, aber variabel.

1. Überprüfen Sie mit den **Voraussetzungen für den Sperrbetrieb**, für welchen **Bereich der Eingangsspannung** tatsächlich Sperrbetrieb vorliegt.

1. Berechnen Sie die **Transistor-Verlustleistung** im Fall des Sperrbetriebs.

## Teil 2 - Sättigungsbetrieb

Führen Sie nun die Berechnung für den Sättigungsbetrieb durch.

1. Berechnen Sie **alle Ströme und Potenziale oder Spannungen** in Abhängigkeit der Eingangsspannung.

1. Ermitteln Sie wieder den **Bereich für die Eingangsspannung, in dem tatsächlich Sättigungsbetrieb** vorliegt.

1. Welcher **Übersteuerungsfaktor** liegt bei einer Eingangsspannung von a) 3 V und b) 5 V vor?

1. Berechnen Sie die **Transistor-Verlustleistung** im Fall des Sättigungsbetriebs für eine Eingangsspannung von 5 V a) mit der exakten Formel b) mit der Formel, die die Verlustleistung der Eingangsseite vernachlässigt. Berechnen Sie die **relative Abweichung**, die durch diese Vernachlässigung entsteht.

## Teil 3 - aktiver Betrieb während des Umschaltens

Bei der Eingangsspannung gibt es noch eine "Lücke": Unterhalb eines Werts liegt Sperrbetrieb vor, oberhalb eines anderen Werts Sättigung. Dazwischen gibt es eine kleine Lücke, in der aktiver Betrieb vorliegt.

1. Berechnen Sie für den aktiven Betrieb, der kurz während des Umschaltens auftritt und möglichst schnell durchlaufen werden soll, **alle Ströme und Potenziale oder Spannungen in Abhängigkeit der Eingangsspannung**. 

1. Berechnen Sie die **Verlustleistung** (Die eingangsseitige Leistung kann vernachlässigt werden), in Abhängigkeit der Eingangsspannung. Zeichnen Sie ein Diagramm (Mathematik-Programm oder KI) und ermitteln Sie anhand dieses Diagramms, wie groß die **maximal auftretende Verlustleistung** ist. 

   Vergleichen Sie diesen Maximal-Wert mit der Verlustleistung im Sperr- und im Sättigungsbetrieb.

## Simulation

Simulieren Sie die Schaltung mit einem Elektronik-Simulationsprogramm (LTspice, Qucs-S, ...). Verwenden Sie eine Eingangsspannung, die sich langsam zwischen 0 V und 5 V ändert (Puls-Quelle mit größeren Rise- und Fall-Zeiten, z.B. 10 ms)

Für die LED verwenden Sie folgendes Diodenmodell:

```spice
.MODEL LED_RED D (IS=93.2P RS=42M N=3.73 BV=4 IBV=10U CJO=2.97P VJ=.75 M=.333 TT=4.32U)
```

Für den Transistor verwenden Sie das Standard-npn-Modell und ändern Sie einen Parameter darin: BF=220 ...das ist die Stromverstärkung:

```spice
.MODEL TRANS220 NPN (BF=220)
```

Vergleichen Sie die simulierten Werte (Potenziale bzw. Spannungen, Ströme, aber auch Übersteuerungsfaktor und Verlustleistungen) mit den berechneten Werten.
