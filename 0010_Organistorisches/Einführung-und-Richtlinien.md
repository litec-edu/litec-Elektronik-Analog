---
title: "Elektronik - Einführung und Richtlinien"
author: Wolfgang Zukrigl
date: 19.08.2026
# Für Markdown-Preview-Encnced - Pandoc-Export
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

# Organistatorisches

In den vorigen Jahrgängen beschäftigte sich ETE mit "Grundlagen der Elektrotechnik". Nun kommen weitere "Kompetenzbereiche hinzu". Im dritten Jahrgang besteht ETE aus den beiden Kompetenzbereichen, die von unterschiedlichen Lehrpersonen unterrichtet werden:

- Grundlagen der Elektrotechnik
- Elektronik

Die Note ist am Ende des Jahres ein Durchschnitt aus beiden Kompetenzbereichen. Allerdings muss jeder Kompetenzbereich positiv abgeschlossen werden, andernfalls ist die Note negativ.

## Meine Ziele und meine Vorgehensweise

Mein Ziel als Lehrer ist es, dass **alle Schüler:innen die im Lehrplan für den Bereich Elektronik vorgesehenen Inhalte verstehen und anwenden können**. Gehen Sie bitte nicht davon aus, dass Sie schon irgendwie "durchkommen" werden, ohne die wesentlichen Inhalte zu verstehen. Ich werde Sie dabei unterstützen, aber Sie müssen auch selbst aktiv mitarbeiten.

## Unterrichtsform

Etwas Neues zu lernen sollte eigentlich Spaß machen, und die Elektronik ist ein interessantes Fachgebiet. Ich werde versuchen, den Unterricht so zu gestalten, dass er interessant ist und Sie motiviert:

1. Theoretische Inputs werde ich möglichst kurz halten und wir werden sofort Rechenbeispiele und praktische Übungen zu diesen Inhalten durchführen. Im Idealfall ist Theorie-Wissen nur dazu da, um die Praxis zu verstehen und anwenden zu können.

1. Ich werde viele theoretische Inhalte anhand von Schaltungssimulationen am Computer demonstrieren. Nutzen Sie diese Möglichkeit, um die Inhalte zu verstehen. Auch neue Inhalte werden mittels Simulation präsentiert, bleiben Sie während der Simulationen also aufmerksam und aktiv.

1. Falls möglich werden wir etwa 20 Prozent der Unterrichtszeit für Übungen mit dem Steckbrett verwenden. Dabei wird entweder eine vorher berechnete Schaltung nachgeprüft, oder es werden andere konkrete Fragestellungen zu einer Schaltung beantwortet. Wir verwenden dazu das Steckbrett und die Bauteile, die im Arduino-Kit enthalten sind, das Sie für den AIIT-Unterricht ohnehin benötigen.

## Leistungsfeststellung

Die erworbenen Kenntnisse werde ich klassisch mit vier Tests pro Jahr überprüfen (am Papier, nur mit Stift, Lineal und eventuell Taschenrechner). Zusätzlich zählt auch die Mitarbeit im Unterricht während des gesamten Schuljahrs sehr stark.

Anwesenheit setze ich voraus, Schwänzen toleriere ich nicht. Grundsätzlich muss bei Fehlen der verpasste Stoff nachgearbeitet werden. Sie müssen mit individuellen Mitarbeitskontrollen rechnen, wenn ich den Verdacht habe, dass Fehlen nicht begründet war. Wurde der verpassete Stoff nicht nachgearbeitet, führt das über die schlechtere Mitarbeit zu einer Verschlechterung der Note. Bei wiederholtem unentschuldigtem Fehlen kann durchaus es zu einer negativen Note kommen.

Wenn Sie im Unterricht aktiv mitarbeiten, und gemachten Unterrichtsstoff vor jeder neuen Stunden 5 Minuten wiederholen, sollte keine oder nur wenig zusätzliche Heimarbeit notwendig sein.

# Grundlegende Voraussetzungen

## Rechnen mit Einheiten

Wir Rechnen immer mit physikalischen Größen, die eine Einheit haben. Auch innerhalb der Rechnung müssen Einheiten verwendet werden: 

- Sie gehen nicht in den Supermarkt und kaufen 100 Wurst, sondern 100 g Wurst.

- Falsch:  $... = \frac { 5 } { 2500 } = 0.002$
  
  Richtig:  $... = \frac {5 V} {2,5 k\Omega} = 2 mA$

- Wir verwenden meist die Ingenieursschreibweise mit geeigneten Einheitenvorsätzen. Dadurch sind die Zahlenwerte meist im Bereich bis 1000 und damit gut vorstellbar. z.B. $2.5 k\Omega$ , $220 \mu F$ , $120 mA$

Eine Zahl *ohne* Einheit kommt nur in zwei Ausnahmefällen vor:

1. Wenn etwas gezählt wird, z.B.: Die Wicklung hat 500 Windungen --> $N = 500$ (ohne Einheit, weil gezählt)

1. Wenn etwas ein Verhältnis ist, z.B.: Die Spannung am Widerstand ist 1/3 der Versorgungsspannung --> $U_R = \frac {1}{3} U_{Versorgung}$ (ohne Einheit, weil Verhältnis). Meist werden solche Verhältnisse in Prozent angegeben, z.B. 33.3%.

## Das notwendige "Gefühl" für Strom und Spannung

Wenn man eine neue Schaltung sieht, muss man erkennen können, wie die Ströme und Spannungen in der Schaltung verteilt sind.

- Ströme können wir uns als geschlossene Kreise in einem Wasser-Rohrleitungssystem vorstellen.
- Bei Spannungen arbeiten wir mit Potenzialen und Potenzial-Unterschieden zwischen *Netzen* (oder Punkten). Die Maschenregel vereinfacht sich dadurch wesentlich.
- Ein *Netz* in einer Schaltung sind alle direkt miteinander verbundenen Punkte.

Zusätzlich verwenden wir Symbole für Versorungsspannungs-Potenziale (z.B. GND und +5V), Eingangsspannungen und Ausgangsspannungen. Die für Versorgungen und Eingangsspannungen notwendigen Spannungsquellen und Verbindungen müssen wir und selbst "hinzudenken". Nur damit ergeben sich wieder geschlossene Kreise für die Ströme.

Bei Tests werden sie oft Schaltungen berechnen müssen, die leicht verändert sind im Vergleich zu den im Unterricht besprochenen Schaltungen. Zum Beipsiel können die Schaltugnen einen zusätzlichen Widertand enthalten. Sie müssen dann erkennen, wie dieser Widerstand das Schaltungsverhalten ändert, wie er also Ströme und Spannungen beeinflusst.
