---
author: Wolfgang Zukrigl
date: 02.09.2026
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

# Übungsaufgabe - Glättungskondensator

In einem Einweggleichrichter mit Glättungs-Kondensator fließt ein Strom $i_{zu}(t)$ durch die Diode zum Knotenpunkt beim Glättungs-Kondensator.

Vom Knotenpunkt nach rechts fließt durch die Last ein vollkommen konstanter Strom von $I_{ab} = 100 mA$.

Als Annäherung an die in der Realität auftretenden komplizierten Stromverläufe wird folgender zufließende Strom $i_{zu}(t)$ verwendet:

![](Bilder/160_zufließender-Strom.svg)

Zum Zeitpunk $t = 5 ms$ ist die Kondensatorspannung gerade auf ihren niedrigsten Wert abgesunken und zwar auf $u_C(t) = u_{aus}(t) = 10 V$.

Berechnen Sie die Kondensator-Spannung (bzw. Ausgangsspannung)  $u_C(t)$ ab $t = 5ms$ für eine Periodendauer zu folgenden Zeitpunkten: t = 5ms; 7,5ms; 10ms; 15ms; 20ms; 25ms.

---

*Lösungshinweis:* Ermitteln Sie während günstig gewählter Zeitintervalle mit Hilfe von Strom-Zeitflächen die von den $i_{zu}(t)$ und $I_{ab}$ transportierten Ladungen $\Delta Q_{zu}$ und $\Delta Q_{ab}$. Nutzen Sie die Ladungserhaltung im Knotenpunkt, um die Änderung der Kodensator-Ladung $\Delta Q_C$ zu bestimmen, und bestimmen Sie daraus die Änderung der Kondensator-Spannung $\Delta u_C$ während des Zeitintervalls.

*Bonusaufgabe:* Versuchen Sie den Verlauf von $u_C(t)$ während $t = 5ms \dots 10ms$ möglichst realistisch in enem Diagrammzu zeichnen. Überlegen Sie dazu: Wie entwickelt sich die Strom-Zeitfläche $\Delta Q_{zu}$ ab dem Zeitpunkt $t = 5ms$ kontinuierlich bis zum Zeitpunkt $t = 10ms$? Wie entwicklt sich gleichzeitig während dieser Zeitspanne die Strom-Zeitfläche $\Delta Q_{ab}$?

