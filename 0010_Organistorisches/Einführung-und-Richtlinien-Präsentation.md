---
marp: true
theme: gaia
paginate: true
math: katex
lang: de
title: "Elektronik - Einführung und Richtlinien"
---

# Elektronik
## Einführung und Richtlinien

Wolfgang Zukrigl

---

# Organisatorisches

ETE (3. Jahrgang) besteht aus zwei Kompetenzbereichen:

- Grundlagen der Elektrotechnik
- Elektronik

- Endnote = Durchschnitt beider Bereiche
- **Jeder Bereich muss positiv sein**, sonst ist die Gesamtnote negativ

---

# Meine Ziele

- Alle Schüler:innen sollen die Lehrplan-Inhalte **verstehen und anwenden** können
- Kein "irgendwie Durchkommen" ohne die wesentlichen Inhalte zu verstehen
- Ich unterstütze – aktive Mitarbeit ist aber notwendig

---

# Unterrichtsform

1. **Kurze Theorie-Inputs**, sofort gefolgt von Rechenbeispielen und Übungen
2. **Schaltungssimulationen** am Computer zur Veranschaulichung
3. Ca. **20 % Steckbrett-Übungen** mit dem Arduino-Kit
   - Berechnete Schaltungen nachprüfen
   - Konkrete Fragestellungen beantworten

---

# Leistungsfeststellung

- **4 Tests pro Jahr** (Papier, Stift, Lineal, ev. Taschenrechner)
- Mitarbeit während des ganzen Jahres zählt stark

**Anwesenheit:**
- Schwänzen wird nicht toleriert
- Verpasster Stoff muss nachgearbeitet werden
- Mitarbeitskontrollen bei Verdacht auf unbegründetes Fehlen
- Wiederholtes unentschuldigtes Fehlen → mögliche negative Note

---

# Rechnen mit Einheiten

Wir rechnen **immer mit physikalischen Größen** inkl. Einheit

**Falsch:**
$$\frac{5}{2500} = 0{,}002$$

**Richtig:**
$$\frac{5\ V}{2{,}5\ k\Omega} = 2\ mA$$

---

# Ingenieursschreibweise

Wir verwenden passende Einheitenvorsätze → Zahlenwerte meist im Bereich bis 1000

Beispiele:
$2{,}5\ k\Omega$ &nbsp;&nbsp; $220\ \mu F$ &nbsp;&nbsp; $120\ mA$

---

# Zahlen ohne Einheit – zwei Ausnahmen

**1. Etwas wird gezählt**
z.B. Wicklung mit 500 Windungen → $N = 500$

**2. Etwas ist ein Verhältnis**
z.B. $U_R = \frac{1}{3}\, U_{Versorgung}$
→ oft als Prozent angegeben, z.B. $U_R$ ist 33,3 % von $U_{Versorgung}$

---

# Gefühl für Strom und Spannung

- **Ströme:** geschlossene Kreise, wie in einem Wasser-Rohrleitungssystem
- **Spannungen:** Potenziale und Potenzial-Unterschiede zwischen *Netzen*
- **Netz** = alle direkt miteinander verbundenen Punkte

→ vereinfacht die Maschenregel wesentlich

---

## Bei Tests

- Schaltungen können **leicht abgewandelt** sein (z.B. zusätzlicher Widerstand)
- Wichtig: erkennen, **wie** sich dadurch Ströme und Spannungen ändern
