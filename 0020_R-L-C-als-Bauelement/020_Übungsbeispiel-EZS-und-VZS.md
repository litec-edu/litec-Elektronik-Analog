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

# Übungsbesipiel EZS und VZS (Erzeuger-Zählpfeil-System und Verbraucher-Zählpfeil-System)

Gegeben ist die folgende Schaltung:

![](Bilder/200_EZS-und-VZS-Beispiel.svg)

**Hinweis**: Normalerweise sind nur die scharz eingezeichneten Dinge in der Aufgabenstellung enthalten: Schaltplan, Bauteile-Werte der Widerstände und Quellen. Die rot, blau und grün eingezeichneten Dinge müssen Sie normalerweise selbst einzeichnen bzw. berechnen.

## Bauteile

1. Welche verschiedenen Bauteile sind in der Schaltung enthalten? Was ist der Unterschied zwischen den beiden Quellen?

## Bezugsrichtungen für Ströme und Spannungen, Potenziale

### Pfeile mit korrekten Bezugsrichtungen für Ströme

Beantworten Sie **gewissenhaft** die folgenden Fragen (Es geht um das "Gefühl für Strom und Spannung"! - Eine korrekte Beantwortung dieser Fragen steht **immer** vor jeder Berechnung von Strömen und Spannungen!):

1. Wie viele Ströme gibt es in der Schaltung? Von wo bis wo fließt jeder Strom? Sind alle Ströme eingezeichnet?

1. Wie ergibt sich ein geschlossenen Stromfluss (wie bei einem Wasserrohrsystem)?

1. Für jeden Strom gibt es zwei mögliche Bezugsrichtungen. Man darf die Bezugsrichtung nicht einfach beliebig wählen, sondern wählt sie wenn möglich so, dass sich später positive Ströme ergeben (der Bezugssinn stimmt dann mit der tatsächlichen Stromrichtung überein). 

   Begründen Sie genau, warum die schon eingezeichneten Bezugsrichtungen gewählt wurden! **Schreiben** Sie sich die zu Grunden liegenden Regeln für die Wahl der Bezugsrichtungen auf!

1. Für einen der Ströme ist die Bezugsrichtung nicht gut vorhersagbar. Für welchen Strom und warum?

### Potenziale

Jeder Punkt in einer Schaltung hat ein **elektrisches Potenzial** - das wären unendlich viele Punkte. Aber: Die meisten Punkte haben das gleiche Potenzial. Man muss nur alle unterschiedlichen Potenziale jeweils einmal einzeichnen.

1. Wie gelangen Sie zu den unterschiedlichen Potenzialen? Diese sind zwar schon als grüne Kästchen (noch ohne Potenzial-Wert) eingezeichnet. **Schreiben** Sie sich aber die zu Grunde liegenden Regeln auf.

### Pfeile mit korrekten Bezugssinn für Spannungen

Prinzipiell kann eine Spannung zwischen zwei beliebigen Punkten in einer Schaltung gemessen oder als Pfeil eingezeichnet werden. Die Spannung ist dabei der Unterschied (Differenz) zwischen den Potenzialen der beiden Punkten.

1. Damit ergibt sich wieder eine unendlich große Möglichkeit an Spannungungspfeilen. Es sind aber nur wenige Spannungen interessant. **Schreiben** Sie auf, welche Spannungen in der Schaltung interessant sind und warum.

1. Für jede Spannung gibt es zwei mögliche Bezugsrichtungen. Man darf die Bezugsrichtung nicht einfach beliebig wählen. Die Pfeilrichtungen sind zwar schon eingezeichnet, aber **begründen** Sie genau, warum die schon eingezeichneten Bezugsrichtungen gewählt wurden! **Schreiben** Sie sich die zu Grunden liegenden Regeln für die Wahl der Bezugsrichtungen auf!

## Berechnung der ersten unbekannten Ströme und Spannungen

Normalerweise müssen nun:

1. Namen für die Ströme und Spannungen vergeben werden (z.B. I1, I2, U1, U2, ...).
1. ein Gleichungssystem aufgestellt werden. 

Auch hier gibt es ein System, wodurch man möglichst wenige Unbekannte Variablen hat. Für die vorliegende Shaltung wäre es möglich, dass nur der mit 3mA gekennzeichnte Strom als einzige Unbekannte übrig bleibt. Dieser könnte zum Beispiel den Namen I2 erhalten, da er durch R2 fließt. Er darf nicht mit Iq2 verwchselt werden, dem Strom durch R3 und die Stromquelle. Mit einer Maschenregel (linke Masche) ergibt sich eine Gleichung, mit der diese Unbekannte berechnet wird.

Im vorliegenden Beispiel wurde diese Rechnung bereits durchgeführt, die Berechnung ergab für diesen Strom einen Wert von 3mA

## Berechnung der restlichen Ströme, Spannungen und Potenziale

1. Verwenden Sie Maschenregel, Knotenregel und Berechnungen mit Potenzialen, um die restlichen Ströme, Spannungen und Potenziale zu berechnen. Zeichnen Sie die Ergebnisse in der Schaltung ein!

   **Tipp**: Es gibt eine einfachere Form der Maschenregel, bei der nur ein Teil einer Masche von einem Anfangs- zu einem End-Potenzial betrachtet wird. Lassen Sie sich diese Form der Maschenregel von Ihrer Lehrperson erklären und verwenden Sie sie bei diesem Beispiel und in Zukunft möglichst geschickt!

1. Versuchen Sie zumindest einen Teil der Berechnungen zu **dokumentieren**!

## Kontrolle

Die letzte in einer Masche berechnete Größen (manchmal nicht die letzte, sondern einige der Größen zwischendurch) lassen sich auf zwei verschiedene Arten berechnen (Ein Srom zum Beispiel mit der Knotenregel und dem ohmschen Gesetz, eine Spannung mit der Maschenregel und dem ohmschen Gesetz). Vergleichen Sie die beiden Ergebnisse. Sie müssen übereinstimmen.

1. Dokumentieren Sie die Kontrolle (beide Berechnungen).

## Leistungen

1. Überlegen Sie noch einmal für jedes Bauteil (Widerstände und Quellen): Wird hoer das EZS oder das VZS verwendet?

1. Berechnen die erzeugte bzw. die verbrauchte Leistung jedes Bauteils.

1. Was bedeutet die negative Leistung bei einem der Bauteile?

1. Berechnen Sie eine Leistungsbilanz:

   - Vergleichen Sie Summe der berechneten verbrauchten mit der Summe der berechneten erzeugten Leistungen.

   - Berechnen Sie Bilanz auch mit den *tatsächlich* erzeugten und verbrauchten Leistungen (die enegative Leistung an einem der Bauteile muss also "postiv gemacht und auf die andere Seite gebracht werden").

