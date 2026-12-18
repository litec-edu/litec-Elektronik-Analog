---
marp: true
theme: gaia
paginate: true
math: katex
lang: de
title: "Dioden"
---

# Dioden

**Wolfgang Zukrigl**

2. September 2026

---

# Was ist eine Diode?

Eine Diode ist ein Halbleiterbauelement mit einem **pn-Übergang**:

**Funktionsweise: Ventil für elektrischen Strom**
- Strom fließt in **eine Richtung** (Durchlassrichtung)
- In der **anderen Richtung sperrt** die Diode

![](Bilder/010_Diode-Schaltsymbol-und-Ring.gif)

---

# Anschlussbezeichnungen

## Anode (A) und Kathode (K)

**Eselsbrücke zum Merken:**

![](Bilder/020_Diode-Anode-und-Kathode.svg)

Ring am Gehäuse = Querbalken im Schaltsymbol ( = Kathode )

---

# Diode in Sperrrichtung

**Kathode hat höheres Potenzial als Anode**

- Die Diode **sperrt** den Stromfluss
- Strom $I_R \approx 0 \, \text{A}$ (nur Leckstrom)
- Spannung $U_R$ liegt über der Diode
- **Verhalten:** Offener Schalter / Unterbrechung

**Wichtig:** Sperrspannung $U_R$ darf nicht $U_{R,\text{max}}$ überschreiten!

---

# Diode in Durchlassrichtung

**Anode hat höheres Potenzial als Kathode**

- Die Diode **leitet** den Strom
- Vorwärtsstrom $I_F$ fließt
- **Durchlassspannung:** $U_F \approx 0,7 \, \text{V}$ (nur bei Silizium)
- **Verhalten:** Ideale, verbrauchende Spannungsquelle

**Einfaches Rechenmodell:**
$$U_F = 0,7 \, \text{V} \quad \text{(für Si-Dioden)}$$

---

**Andere Materialien:**
- LED: $U_F = 1,8 \ldots 3,3 \, \text{V}$
- Schottky: $U_F = 0,3 \ldots 0,5 \, \text{V}$

# I-U-Kennlinie einer Diode (realistisch)

![](Bilder/060_Kennlinie-1N4148-aus-Simulation.svg)

---

# I-U-Kennlinie — vereinfachtes Modell

![](Bilder/070_Kennlinie-Näherung.svg)

- **Sperrbetrieb** $I \approx 0$, $U_F < \text{Schwellenspannung}$
- **Durchlassbetrieb** $U_F = \text{Schwellenspannung}$, $I_F > 0$

---

# Noch nicht leitende Diode

**Übergangsbereich:** $0 \, \text{V} < U_F < 0,7 \, \text{V}$

Im vereinfachten Modell:
- Diode sperrt noch, also $I_F \approx 0 \, \text{A}$

**neuer Sperrbereich des Modells:**
$$-\infty < U_F < 0,7 \, \text{V}$$

---

# Kenngrößen — Maximum Ratings

**Absolute Maximum Ratings (kritisch!):**

| Größe | Bedeutung | Typischer Wert |
|-------|-----------|-----------------|
| $U_{R,\text{max}}$ | Max. Sperrspannung | 75 V (1N4148) |
| $I_{F,\text{max}}$ | Max. Durchlassstrom (Mittelwert) | 200 mA |
| $T_{\text{j,max}}$ | Max. Sperrschicht-Temperatur | 125 °C |

⚠️ **Diese Grenzen nicht überschreiten!**

---

# Kenngrößen - Electrical Characteristics

| Größe | Bedeutung | Typischer Wert |
|-------|-----------|-----------------|
| $U_F$ | Durchlassspannung | 0,7 V |
| $t_{rr}$ | Reverse Recovery Time | 4 ns (1N4148) |

---

# Betriebsarten einer Diode

**1. Sperrbereich:**: $-U_{R,\text{max}} < U_F < 0,7 \, \text{V}$, $I_F \approx 0 \, \text{A}$

**2. Durchlassbereich:** $U_F \approx 0,7 \, \text{V}$, $I_F > 0 \, \text{A}$

**Neu: 3. Durchbruchbereich** $U_R > U_{R,\text{max}}$, $I_R > 0 \, \text{A}$, Hohe Verlustleistung schon bei kleinen Strömen! ⚠️

---

![](Bilder/095_Kennlinie_Diode_1N914-mit-Durchbruch.svg)

---

# Zenerdioden

**Spezielle Dioden, die den Durchbruch nutzen!**

**Eigenschaften:**
- Definierte Durchbruchspannung $U_Z$ (z.B. 5 V)
- Wird gezielt im **Sperrbereich** betrieben
- Schaltsymbol: Querbalken mit kleinem "Haken"

---

**Vereinfachtes Modell:**
- Im Durchbruch: $U_R = U_Z$ (konstant), $I_R = - $I_F > 0$
- Im Sperrbereich sonst: $I_R = 0 \, \text{A}$, $-0,7 \, \text{V} < U_R < U_Z$
- Im Durchlassbereich: wie normale Diode $-U_R = U_F = 0,7 \, \text{V}$: $I_F = -$I_R > 0$

**Anwendung:** Spannungsstabilisierung

---

# Temperaturabhängigkeit

**Kritischer Effekt:** Mit steigender Temperatur sinkt die Durchlassspannung!

**Verschiebung der Kennlinie:**
$$\Delta U_F = -2 \, \text{mV/K}$$

**Beispiel:** Temperaturanstieg um 50 K
$$\Delta U_F = -2 \, \text{mV/K} \times 50 \, \text{K} = -100 \, \text{mV}$$

Durchlassspannung: 0,7 V → 0,6 V ⚠️

---

# Thermische Instabilität

- Dioden nur mit strombegrenzeden Maßnahmen betreiben (**Vorwiderstand**)
- Keine Parallelschaltung von Dioden ohne besondere Maßnahmen (z.B. Doppeldioden auf gleichem Chip)
- Keine Serienschaltung von Dioden ohne besondere Maßnahmen

---

# Verpolschutz-Diode — Serie

![](Bilder/120_Verpolungsschutz_Diode_Seriell.png)

**Normalfall (richtige Polung):** Diode leitet, Spannung an Last: $U_{\text{Versorgung}} - 0,7 \, \text{V}$

**Fehlerfall (verpolt):** Diode sperrt, Kein Strom → Last geschützt

**Nachteile:** Spannungsverlust, Verlustleistung

---

# Verpolschutz-Diode — parallel

![](Bilder/130_Verpolungsschutz_diode-parallel.png)

**Normalfall (richtige Polung):** Diode sperrt, Keine Verluste!

**Fehlerfall (verpolt):** Diode leitet, Sicherung schmilzt

**Vorteile/Nachteile:** ✅ Keine Verluste im Normalbetrieb, ❌ Sicherung muss ggf. gewechselt werden

---

# Fragen?
