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

# Übungsaufgabe Spannung und Strom bei der Spule

Der folgende Strom-Verlauf durch eine Spule mit einer Induktivität von $L = 100 µH$ wurde gemessen. Berechnen Sie den zeitlichen Verlauf der Spannung an der Spule $u_L(t)$.

![](Bilder/400_Strom-durch-Spule.svg)

**Tipps**:

1. Verwenden Sie die Formel aus dem Skriptum for die Strom-Änderung $\Delta i_L$ bei einer Spule. Formen Sie diese auf die Spannung $u_L$ um.
1. In der umgeformten Formel kommt der Term $\frac{\Delta i_L}{\Delta t}$ vor. Dieser Term ist die Änderungsrate des Spulenstroms in Ampere pro Sekunde (A/s). In einem Diagramm ist die Änderungsrate die Steigung der Kurve.
1. Berechnen Sie zuerst für alle Zeitpunkte im Bereich $t = 0 ... 9 \mu s$ diese Steigung. Erstellen Sie dazu eine Tabelle mit Zeitintervallen, in denen sich die Steigung nicht ändert.
1. Mit dem Steigungswert können Sie dann die Spannung an der Spule berechnen. Verwenden Sie eine zweite Tabellenspalte für die Spannung.
1. Zuletzt zeichnen Sie ein Diagramm mit der Spannung an der Spule $u_L(t)$ über der Zeit $t$.