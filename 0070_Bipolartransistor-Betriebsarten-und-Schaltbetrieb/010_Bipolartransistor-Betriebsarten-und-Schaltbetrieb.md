---
title: "Bipolartransistor - Betriebsarten und Schalter"
author: Wolfgang Zukrigl
date: 07.12.2026
# Für Markdown-Preview-Enhanced - Pandoc-Export
colorlinks: true
toc: true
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

# Vorbemerkung

Dieses Kapitel ist ein erster Einstieg in die Funktionsweise von Bipolartransistoren. Es werden nur jene Grundlagen behandelt, die für das Verständnis der Verstärker- und Schaltfunktion notwendig sind.

In späteren Kapiteln werden wir ein genaueres Bild des Verhaltens von Bipolartransistoren entwickeln.

# Grundlegendes Verhalten eines Bipolartransistors

Wie schon erwähnt, werden Transistoren entweder als **Verstärker** oder als **Schalter** eingesetzt.

## Ein- und Ausgangsseite

Vom Transistor aus gesehen, ergibt sich oft die folgende Situation in einer Schaltung:

![](Bilder/010_Ein-und-Ausgangsseite.svg)

Auf der linken Seite (**Eingangsseite**, Steuerstromseite) erzeugt eine Signal-Spannungsquelle einen **Basisstrom** $i_B(t)$. Dieser Basisstrom steuert, wie viel **Kollektorstrom** $i_C(t)$ auf der rechten Seite (**Ausgangsseite**, Laststromseite) fließt. 

*Hinweise:*

- Wird der **Transistor als Schalter** verwendet, ist der gestrichelt eingezeichnete **Emitterwiderstand $R_E$ nie vorhanden**. Nur beim Verstärkerbetrieb kann ein Emitterwiderstand zur Gegenkopplung sinnvoll sein.

- Der Emitterstrom $i_E(t)$ spielt nur dann eine Rolle, wenn $R_E$ in der Schaltung vorhanden ist. Ansonsten fließt $i_E(t)$ durch kein Bauteil, verursacht daher keine Spannungsabfälle, beeinflusst die Schaltung nicht weiter und wird in keiner Berechnung benötigt.

- Unterhalb des Transistors teilt sich $i_E(t)$ wieder in Basisstrom $i_B(t)$ und Kollektorstrom $i_C(t)$ auf.

## Basis-Emitter-Diode

Die auf der Eingangsseite vorkommende Basis-Emitter-Strecke verhält sich wie eine **Diode (einfacher pn-Übergang)**.

Diese Basis-Emitter-Diode kann entweder im Sperrbetrieb sein oder im Durchlassbetrieb.

# Betriebsarten des Transistors

Es gibt vier Betriebsarten eines Transistors, davon sind drei für die Praxis wichtig.

## Sperrbetrieb

Die Basis-Emitter-Diode ist nicht leitend: $U_{BE} < 0,7\,V$ $\Longrightarrow$ Der Steuerstrom $I_B \approx 0$.

**Auch der gesamte Transistor ist dann im so genannten Sperrbetrieb**. Die Kollektor-Emitter-Hauptstrecke am Ausgang ist **wie ein offener Kontakt** und $I_C \approx 0\,A$.

![](Bilder/020_Sperrbetrieb.svg)

## Aktiver Betrieb

Ausgehend vom Sperrbetrieb mit $I_B=0$ wird nun auf der Eingangsseite der **Basisstrom langsam erhöht** (die Basis-Emitter-Diode wird also vom Sperr- in den Durchlassbetrieb versetzt).

An der Basis-Emitter-Diode fallen $U_{BE} \approx 0,7\,V$ ab.

Nach dem Sperrbetrieb mit $I_B = 0$ stellt sich nun zuerst bei **"kleinen" Basisströmen** die **aktive Betriebsart** des Bipolartransistors ein.

Der Basisstrom bewirkt, dass **auch auf der Ausgangsseite ein Kollektorstrom $I_C$** fließt.

![](Bilder/030_aktiver-Betrieb.svg)

Im aktiven Betrieb wirkt der Transistor wie ein Strom-Verstärker.

**Mit dem kleinen, auf der Eingangsseite vorgegebenen Basisstrom steuert man die große Menge an Kollektorstrom**.

Mit etwa 5 % Genauigkeit lassen sich die realen Verhältnisse auf ein sehr einfaches Modell abbilden:

$$ i_C(t) = B \cdot i_B(t) $$

Dabei ist $B$ die einheitenlose **Stromverstärkung** des jeweiligen Transistors (sie ist einheitenlos, weil sie eine Verhältnisgröße ist - nämlich das Verhältnis von Kollektor- zu Basisstrom). Im Datenblatt findet man dafür einen Wert $h_{FE}$, den man als $B$ verwenden kann.

Größenordnung für die Stromverstärkung: Bei Kleinsignal-Transistoren ist $B$ im Bereich 100 bis 1000. Beim BC547B und BC557B rechnet man oft mit $B=200$. Bei Bipolar-Leistungstransistoren ist $B=40$ ein typischer Wert (BD139, BD140).

Für diese Stromverstärkung gibt es ein sehr anschauliches Wasser-Vergleichsmodell auf [Wikipedia](https://de.wikipedia.org/wiki/Bipolartransistor).

![](Bilder/035_Transistor_animation.gif)

Quelle: Stefan Riepl (Quark48 21:02, 2. Dez. 2007 (CET)), CC BY-SA 2.0 DE, via [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Transistor_animation.gif)

## Sättigungsbetrieb

Bisher wurde von einem **"kleinen" Basisstrom** $I_B$ gesprochen, mit dem der Transistor im **aktiven Betrieb** war. Verwendet man hingegen einen **"großen" Basisstrom** $I_B$, so geht der Transistor vom aktiven Betrieb in die **Sättigungs-Betriebsart** über.

Der konkrete Wert für den Basisstrom, bei dem dieser **Übergang** erfolgt, hängt dabei **nicht vom Transistor, sondern vom Rest der Schaltung** ab:

Wird der Basisstrom von 0 weg erhöht, ist der Transistor zuerst im aktiven Betrieb. Mit der Erhöhung von $I_B$ steigt aber auch $I_C$ wegen $I_C = B \cdot I_B$ proportional zu $I_B$ an. Der Rest der Schaltung bewirkt dabei folgendes: **Anfangs** wird sich bei noch kleinem $I_B$ und $I_C$ eine **große Kollektor-Emitter-Spannung** $U_{CE}$ einstellen. Wenn aber $I_B$ und damit $I_C$ größer werden, steigen andere Spannungsabfälle in der Schaltung (vor allem am Kollektorwiderstand $R_C$) und dadurch **sinkt $U_{CE}$**. Grund dafür ist die Maschenregel bzw. die Betrachtung mit Potenzialen.

Die Kollektor-Emitter-Spannung kann aber nicht negativ werden, und tatsächlich kann sie nicht einmal ganz null werden. Es muss immer eine kleine Restspannung übrig bleiben. Der niedrigste mögliche Wert für die Kollektor-Emitter-Spannung ist die so genannte Kollektor-Emitter-Sättigungsspannung $U_{CE,sat} \approx 0,2\, \text{V}$.

Damit ergibt sich folgendes Ersatzschaltbild für einen Transistor in Sättigung. Dieses stellen wir uns beim Rechnen anstelle des Transistors vor:

![](Bilder/040_Sättigungs-Betrieb.svg)

## Simulation

In der folgenden Simulation werden hintereinander alle drei Betriebsarten durchlaufen: Der Basisstrom ist zuerst null und wird dann langsam erhöht. Der Transistor wechselt vom Sperrbetrieb zuerst in den aktiven Betrieb und dann in den Sättigungsbetrieb:

![](Bilder/050_Betriebsarten-durchlaufen.svg)

Erläuterungen:

1. Eine zeitlich veränderbare Eingangs-Spannungsquelle liefert über einen Basis-Vorwiderstand $R_B = 150\,k\Omega$ den Basisstrom $i_B$ für die Basis-Emitter-Diode.

1. Auf der Ausgangsseite liegen ein Kollektorwiderstand $R_C = 1\,k\Omega$ und die Kollektor-Emitter-Strecke des Transistors in Serie an einer DC-Versorgungsspannung von 5 V.

1. Die Eingangsspannung ist von $t = 0 \ldots 1 ms$ konstant 0 V und steigt dann von $t = 1 ms \ldots 10 ms$ von 0 V auf 5 V. 

   Kurze **Übungsaufgabe:** Berechnen Sie die Änderungsrate der Eingangsspannung in V/ms und in V/s.

   Kurze **Übungsaufgabe:** Berechnen Sie den Basisstrom $I_B$ und die Basis-Emitter-Spannung $U_{BE}$ für folgende Eingangsspannungswerte: 0 V, 0,5 V, 0,7 V, 0,8 V und 5 V. Vergleichen Sie Ihre Ergebnisse mit den simulierten Werten oben.

1. Erst ab etwa $t = 2 ms$ ist die Eingangsspannung so groß, dass die Basis-Emitter-Diode zu leiten beginnt. Vorher, im Zeitbereich $t = 0 ms \ldots 2 ms$, ist der Transistor im **Sperrbetrieb**: $\Longrightarrow I_C = 0$. Damit ergibt sich eine Kollektor-Emitter-Spannung $U_{CE} = 5\,V$.

   Kurze **Übungsaufgabe**: Erklären Sie, warum bei $I_C = 0$ sich $U_{CE} = 5\,V$ ergibt.

1. Dann fließt von $t = 2 ms$ bis etwa $t = 7 ms$ ein **"kleiner" Basisstrom** und der Transistor ist im Zeitbereich $t = 2 ms \ldots 7 ms$ im **aktiven Betrieb**: $\Longrightarrow I_C = B \cdot I_B$

   Mit zunehmender Eingangsspannung steigen der Basisstrom und der Kollektorstrom, und dadurch **sinkt die Kollektor-Emitter-Spannung $U_{CE}$**. Der Grund für das sinkende $U_{CE}$ ist aber **nicht der Transistor, sondern der Rest der Schaltung**.

1. Ab etwa $t = 7 ms$ bis zum Ende der simulierten Zeitspanne, also im Zeitbereich $t \approx 7 ms \ldots 10 ms$, ist der **Basisstrom so groß**, dass der Transistor im **Sättigungs-Betrieb** ist: 

   Ab $t \approx 7 ms$ steigt der Kollektorstrom $I_C$ nicht mehr weiter an.

   Bei $t \approx 7 ms$ ist die Kollektor-Emitter-Spannung $U_{CE}$ auf nicht ganz null abgesunken, und bleibt danach auf diesem kleinen Wert: Bei Berechnungen verwenden wir $U_{CE,sat} \approx 0,2\,V$.

   Kurze **Übungsaufgabe**: Berechnen Sie für den Sättigungsbetrieb den Kollektorstrom $I_C$ und vergleichen Sie das Ergebnis mit den oben simulierten Werten.

## Invers-Betrieb

Es gibt noch eine vierte Betriebsart, nämlich den **Invers-Betrieb**.

In der Praxis ist diese Betriebsart nicht wichtig (Mir ist bisher nur eine einzige Schaltung begegnet, bei der ein Bipolartransistor absichtlich im Invers-Betrieb betrieben wird).

Der Invers-Betrieb tritt meist dann auf, wenn man eine neue Schaltung aufbaut und dabei **versehentlich Kollektor und Emitter vertauscht**. Das Ergebnis ist, dass der Transistor zwar funktioniert, aber so schlecht, dass die gesamte Schaltung meist nicht funktioniert.

# Rechenmodell für den npn-Transistor

Oft kann man nicht vorhersehen, in welcher Betriebsart (aktiv oder Sättigung) sich ein Transistor befindet. In diesem Fall nimmt man eine der Betriebsarten an und überprüft nach der Rechnung, ob diese tatsächlich vorliegt:

| Betriebsart | Rechenansatz | Voraussetzungen (nach der Rechnung überprüfen!) |
| ---- | ---- | ---- |
| Sperrbetrieb  | $I_B = 0$ | $U_{BE} < 0,7\,V$ |
|   |   |   |
| aktiver Betrieb | $U_{BE} = 0,7\,V$ und $I_C = B \cdot I_B$ | $I_B > 0$, $I_C > 0$ und $U_{CE} > U_{CE,sat}$ (0,2 V) |
|   |   |   |
| Sättigungsbetrieb  | $U_{BE} = 0,7\,V$ und $U_{CE} = U_{CE,sat} = 0,2\,V$ | $I_B > 0$ und $0 < I_C < B \cdot I_B$ |

Mit der Zeit werden Sie ein Gefühl dafür entwickeln, welche Betriebsart sich einstellt, und müssen nicht jede der drei Betriebsarten annehmen, durchrechnen und überprüfen. Stattdessen werden Sie gleich beim ersten Mal die richtige Annahme treffen, die Schaltung damit durchrechnen und danach die Annahme überprüfen.

*Tipp dazu:* Schätzen Sie anhand der im Ein- und Ausgangskreis vorkommenden Widerstände ab, ob der Basisstrom klein oder groß ist, und zwar im Vergleich zum erwarteten Kollektorstrom dividiert durch die Stromverstärkung.

An dieser Stelle kommt die **Übungsaufgabe** npn-Transistor – Betriebsarten.

# Rechenmodell für den pnp-Transistor

Beim pnp-Transistor liegen prinzipiell die gleichen Verhältnisse vor, nur sind alle Ströme und Spannungen im Vergleich zum npn-Transistor **in die andere Richtung**. Daher heißen die Spannungen beim pnp-Transistor auch:

- $U_{EB}$, die Spannung vom Emitter zur Basis (Diode, im Durchlassbetrieb etwa 0,7\,V)
- $U_{EC}$, die Spannung vom Emitter zum Kollektor.

Die Stromrichtungen beim pnp-Transistor drehen sich im Vergleich zum npn-Transistor um:

- $I_B$ fließt aus der Basis heraus.
- $I_C$ fließt aus dem Kollektor heraus.
- $I_E$ fließt in den Emitter hinein.

Vergleich der Ströme und Spannungen bei npn und bei pnp:

![](Bilder/070_Ströme-und-Spannungen-bei-npn-vs-pnp.svg)

Abgesehen davon gilt aber das Gleiche wie beim npn-Transistor. Es gibt die gleichen Betriebsarten und die gleichen Bedingungen für die jeweiligen Betriebsarten:

| Betriebsart | Rechenansatz | Voraussetzungen (nach der Rechnung überprüfen!) |
| --- | --- | --- |
| Sperrbetrieb | $I_B = 0$  | $U_{EB} < 0,7\,V$ |
|  |  |  |
| aktiver Betrieb | $U_{EB} = 0,7\,V$ und $I_C = B \cdot I_B$  | $I_B > 0$, $I_C > 0$ und $U_{EC} > U_{EC,sat}$ (0,2 V)   |
|  |  |  |
| Sättigungsbetrieb  | $U_{EB} = 0,7\,V$ und $U_{EC} = U_{EC,sat} = 0,2\,V$  | $I_B > 0$ und $0 < I_C < B \cdot I_B$ |

Die Ersatzmodelle, die man sich anstelle eines pnp-Transistors vorstellen kann, sehen für die drei Betriebsarten folgendermaßen aus:

![](Bilder/080_Ersatzmodelle-pnp-Transistor.svg)

An dieser Stelle kommt die **Übungsaufgabe** pnp-Transistor – Betriebsarten.

# Spannungen und Ströme beim Transistor

Man verwendet beim Bipolartransistor immer die folgenden Spannungen und Ströme. 

1. Auf der Eingangsseite:

   - Spannung an Basis-Emitter-Strecke $U_{BE}$ beim npn- und $U_{EB}$ beim pnp-Transistor
   - Basisstrom $I_B$. Beim npn-Transistor in die Basis fließend, beim pnp-Transistor aus der Basis heraus fließend

1. Auf der Ausgangsseite:

   - Spannung $U_{CE}$ an der Kollektor-Emitter-Strecke beim npn-Transistor bzw. die Spannung $U_{EC}$ an der Emitter-Kollektor-Strecke beim pnp-Transistor
   - Kollektorstrom $I_C$. Beim npn-Transistor in den Kollektor fließend, beim pnp-Transistor aus dem Kollektor heraus fließend.

1. Emitterstrom $I_E$. Dieser wird nur dann verwendet, wenn er durch ein Bauteil fließt und daher für die Schaltungsberechnung benötigt wird. Wenn er benötigt wird, fließt er beim npn-Transistor aus dem Emitter heraus und beim pnp-Transistor in den Emitter hinein.

Die **Spannung zwischen Kollektor und Basis** werden wir für die Schaltungsberechnung **nie verwenden**. Maschen werden nie so gelegt, dass sie diese Spannung beinhalten. Nur wenn man eine solche Masche (in Ausnahmesituationen) benötigt, legt man mit der Masche einen "Umweg" über den Emitter ein: Von der Basis zum Emitter (über $U_{BE}$) und dann weiter vom Emitter zum Kollektor (über $-U_{CE}$).

An dieser Stelle folgt die **Steckbrett-Übungsaufgabe** "Betriebsarten durchlaufen"

# Transistor als Schalter

Zweck des Schaltbetriebs mit Transistoren: Lasten, die **größere Ströme** benötigen als eine Signalquelle bereitstellen kann, an die Versorgungsspannung zu schalten, oder von der Versorgungsspannung abzuschalten. Auch **größere Versorgungsspannungen** (im Vergleich zur kleineren Steuerspannung) sind möglich.

Vergleich **npn-Transistor-Schalter** - Relais:

![](Bilder/100_Relais-Pendant.svg)

Es gibt zwei Varianten zur Anordnung von Schalt-Kontakt und Last. In unseren Breiten ist eher die High-Side-Switch-Variante üblich (im SPS-Bereich entspricht das den Source-Ausgängen. Im Gegensatz dazu stellt das Bild oben einen Low-Side-Switch bzw. SPS-Sink-Ausgang dar). Diese kann man **mit einem pnp-Transistor** realisieren:

![](Bilder/110_Relais-Pendant-pnp.svg)

*Hinweise*: 

- Anstelle einer Steuerspannungsquelle kann man im Bild oben sowohl beim Relais als auch beim Transistor einen Hilfs-Kontakt verwenden, der die Steuerklemme mit GND verbindet.
- Es geht nicht nur um das Schalten höherer Ströme bzw. Spannungen. Wie im Relaisbereich auch können mit Hilfskontakten ganze Steuerungen aufgebaut werden. Letztendlich sind in integrierten digitalen Schaltkreisen (ICs) zum allergrößten Teil Schalt-Transistoren verbaut, die eine spezielle Steuerungslogik umsetzen.

## Betriebsarten für den Schaltbetrieb

Die Kollektor-Emitter-Strecke soll einen Relais-Schaltkontakt ersetzen. Deshalb wird ein Schalttransistor zwischen den zwei Betriebsarten hin und hergeschaltet.

- **Sperrbetrieb:** Kein Kollektorstrom $I_C=0$. Das entspricht einem offenen Schalter. Die gesamte Versorgungsspannung fällt an der Kollektor-Emitter-Strecke ab (zumindest bei ohmscher Last).
- **Sättigungsbetrieb:** Der Sättigungsbetrieb entspricht dem geschlossenen Schalter. Die Kollektor-Emitterstrecke sollte im Idealfall wie ein geschlossener Schalter einen Kurzschluss bilden. Allerdings ist das nicht ganz der Fall. Für einen perfekten Kurzschluss müsste $U_{CE} = 0$ sein. Tatsächlich bleibt aber eine kleine Sättigungsspannung $U_{CE,sat} \approx  0,2\,\text{V}$ an der Kollektor-Emitter-Strecke übrig.

Der **aktive Betrieb wird immer nur ganz kurz durchlaufen**: Und zwar sowohl beim Einschalten, also beim Wechseln zwischen Sperr- und Sättigungsbetrieb, als auch beim Ausschalten, also beim Wechsel vom Sättigungs- in den Sperrbetrieb. Dieser Wechsel sollte **möglichst schnell** erfolgen, da während des Umschaltens hohe Verlustleistungen im Transistor auftreten (wie wir weiter unten noch analysieren werden).

## Übersteuerungsfaktor $ü$

Der eingeschaltete Transistor muss sicher im Sättigungsbetrieb betrieben werden. Gelangt er wegen eines Berechnungsfehlers nicht in den Sättigungsbetrieb, sondern bleibt im aktiven Betrieb, so ist die **Gefahr einer Überlastung und Zerstörung** des Transistors sehr groß.

Voraussetzung für den Sättigungsbetrieb:

$$ I_C < B \cdot I_B  \quad \Rightarrow \quad I_B > \frac{I_C}{B} $$

Das Problem ist, dass die **Stromverstärkung B eine sehr große Bauteilstreuung** aufweist. Sie ist z.B. beim BC547B irgendwo zwischen 200 und 450.

Die Lösung ist, dass man einen **so genannten Übersteuerungsfaktor $ü$** einführt. Zuerst wird mit einem gewählten Wert von B (z.B. wird für den BC547B oft der Wert 220 verwendet) jener **Basisstrom $I_{B0}$ berechnet, der den Transistor an den Übergangspunkt zwischen aktivem und Sättigungsbetrieb** bringt. Der Laststrom bzw. Kollektorstrom $I_C$ wurde dabei schon vorher berechnet:

$$ I_{B0} = \frac{I_C}{B} $$

Dann **wählt** man einen Übersteuerungsfaktor $ü$ **meist im Bereich 3 bis 10. Sehr oft wird der Wert $ü=5$** gewählt. 

Man lässt dann im eingeschalteten Zustand einen **tatsächlichen Basisstrom** über die Basis-Emitter-Strecke fließen, der **um den Faktor $ü$ größer** ist als der mindestens notwendige Strom $I_{B0}$:

$$ I_{B} = ü \cdot I_{B0} = ü \cdot \frac{I_C}{B} $$

Durch **geeignete Dimensionierung des Basis-Vorwiderstands** (bzw. weiterer Widerstände auf der Eingangsseite) wird dieser Basisstrom durch die Basis-Emitter-Strecke vorgegeben.

# Verlustleistung 
 
Die Verlustleistung in einem Bipolartransistor ist die Summe der beiden elektrischen Leistungen, die auf der Eingangsseite und auf der Ausgangsseite dem Transistor zugeführt werden. Damit ergibt sich:

$$ P_V = U_{BE} \cdot I_B + U_{CE} \cdot I_C $$

...bzw. verwendet man beim pnp-Transistor in der Formel oben $U_{EB}$ und $U_{EC}$

Meistens ist die auf der Eingangsseite zugeführte Leistung $U_{BE} \cdot I_B$ viel kleiner als die auf der Ausgangsseite auftretende Verlustleistung $U_{CE} \cdot I_C$. Daher wird für Überschlagsrechnungen meistens die vereinfachte Version verwendet:

$$ P_V \approx U_{CE} \cdot I_C \quad \text{bzw.} \quad P_V \approx U_{EC} \cdot I_C$$

An dieser Stelle folgen die **Übungsaufgaben** "npn-Transistor als Schalter" und "nicht funktionierender High-Side-Switch".
