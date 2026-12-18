---
marp: true
theme: gaia
paginate: true
math: katex
lang: de
title: "Gleichrichter"
---

# Gleichrichter

**Wolfgang Zukrigl**

24. November 2026

---

# Grundlegendes

- **Eingangsspannung eines Gleichrichters:** sinusförmige **Wechselspannung**
- **Ausgangsspannung:** mehr oder weniger stabile **Gleichspannung**
- Nur Dioden → stark schwankende Gleichspannung
- Mit **Glättungskondensator** → stabiler
- Rest-**Welligkeit** (**Ripple**, **Brummspannung**) → weiter glätten mit **Linearspannungsregler**

---

# Trafo-Netzteil — Stufen

**Netztrafo** – **Brückengleichrichter** – **Glättungskondensator** – **Linearspannungsregler (7805)** – **Last**

![width:25cm](Bilder/010_Netzteil-Gesamtschaltplan.svg)

---

# Einweggleichrichter ohne Glättung

- Eine Diode lässt Strom nur in **eine Richtung** durch
- Ausgang: pulsierende Gleichspannung, **nur aus der positiven Halbwelle**
- Diode leitet erst ab **0,7 V** (Durchlassspannung)- Eine Diode lässt Strom nur in **eine Richtung** durch

![width:20cm](Bilder/020_qucs-Einweggleichrichter.svg)

---

# Einweggleichrichter — zwei Fälle

1. $u_{ein}(t) < 0{,}7\,V$: Diode **sperrt**, $u_{aus}(t) = 0\,V$, $i_L(t) = 0\,A$
2. $u_{ein}(t) > 0{,}7\,V$: **Diode leitet**, $u_{aus}(t) = u_{ein}(t) - 0{,}7\,V$

![width:15cm](Bilder/030_Zeitverlauf-Einweggleichrichter.svg)

---

# Brückengleichrichter ohne Glättung

- **Vier Dioden** → negative Halbwelle wird umgekehrt
- Nur positiver Strom durch die Last

![width:15cm](Bilder/040_qucs-Brueckengleichrichter.svg)

---

# Brückengleichrichter — drei Fälle

1. $\left|u_{ein}(t)\right| < 1{,}4\,V$: **Alle vier Dioden sperren**, $u_{aus}(t) = 0\,V$
2. $u_{ein}(t) > 1{,}4\,V$: **D1 und D4 leiten, D2 und D3 sperren**

![width:15cm](Bilder/050_pos-Halbschwingung.svg)

---

3. $u_{ein}(t) < -1{,}4\,V$: **D2 und D3 leiten, D1 und D4 sperren**

$u_{ein}(t)$ und $i_{ein}(t)$ negativ → $-u_{ein}(t)$ und $-i_{ein}(t)$ positiv

![width:15cm](Bilder/060_neg-Halbschwingung.svg)

---

# Brückengleichrichter - zeitl. verläufe

- Fälle 2 und 3 (ein Diodenpaar leitet): $u_{aus}(t) = \left|u_{ein}(t)\right| - 1{,}4\,V$

![width:14cm](Bilder/070_Zeitverlauf-Brueckengleichrichter.svg)

---

# Glättungskondensator

- **Meist eine große Kapazität**, parallel zur Last
- Sorgt für „glatteren" Verlauf (weniger Welligkeit)

![width:15cm](Bilder/075_Glättungskondensator.svg)

---

# Kondensator — Grundlagen

- **Knotenregel:** $i_C(t) = i_{zu}(t) - i_{ab}(t)$
- **Verbraucherzählpfeilsystem:** $i_C = C \cdot \frac{\Delta u_C}{\Delta t}$
- $i_C \Delta t$ = **Ladung** $\Delta Q$ in **Coulomb** (C)
- positives $i_C$ → **Laden** ($u_C$ steigt), negatives $i_C$ → **entladen** ($u_C$ sinkt)
- Ladung = **Fläche unter der Strom-Zeit-Kurve**
- Flächen unterhalb der Zeitachse sind **negativ**, oberhalb **positiv**
- **Ladungserhaltung**: $\Delta Q_C = \Delta Q_{zu} - \Delta Q_{ab}$

---

# Einweggleichrichter mit Glättung

![width:25cm](Bilder/080_qucs-Einweggleichrichter-mit-Glättung.svg)

---

![height:16cm](Bilder/090_Zeitverläufe_Einweggleichrichter-mit-Glättung.svg)

---

- **Diode leitet**, während die Ausgangsspannung **steigt**: $u_{aus}(t) = u_{ein}(t) - 0{,}7\,V$, $i_{zu}(t) = i_C(t) + i_L(t)$
- **Diode sperrt**, während die Ausgangsspannung **abnimmt**: Kondensator gibt Energie ab, $i_C(t) = -i_L(t)$

---

# Einweggleichrichter — Stromflüsse

![height:6cm](Bilder/093_Einweggleichrichter-Stromfluss-Diode-sperrt.svg)

![height:6cm](Bilder/095_Einweggleichrichter-Stromfluss-Diode-leitet.svg)

---

# Brückengleichrichter mit Glättung

![height:13cm](Bilder/100_Brueckengleichrichter-mit-Glättung.svg)

---

![height:17cm](Bilder/110_Zeitverläufe_Brückengleichrichter-mit-Glättung.svg)

---

- **Dioden sperren**, während die Ausgangsspannung abnimmt
- **Dioden leiten**, während die Ausgangsspannung steigt: $u_{aus}(t) = \left|u_{ein}(t)\right| - 1{,}4\,V$

---

# Stromflüsse Brückengleichrichter mit Glättung

- Sperrphase: **Kondensator wirkt als Quelle**: $i_C(t) = -i_L(t)

![height:7cm](Bilder/103_Strom-Sperrphase.svg)

---

- **Strom teilt sich auf** (Leitphase): $i_{zu}(t) = i_C(t) + i_L(t)$
- Kondensator wird nachgeladen

![height:8cm](Bilder/104_Strom-Leitphase-D1-D4.svg)        ![height:8cm](Bilder/105_Strom-Leitphase-D2-D3.svg)

---

# Analyse der Stromverläufe 

Brückengleichrichter mit Glättung:

- **Periodendauer:** 10 ms, davon **Leitphase** ≈ 2,5 ms, **Sperrphase** ≈ 7,5 ms
- **Laststrom** konstant,  $i_{zu}(t)$ **pulsierend**
- **zufließender Strom**: hoher **Spitzenwert** (Faktor 6,5 über Laststrom)

---

Einweggleichrichter mit Glättung:

- **Periodendauer:** 20 ms, davon **Leitphase** ≈ 3 ms, **Sperrphase** ≈ 17 ms
- **zufließender Strom**: hoher **Spitzenwert** (Faktor 10 über Laststrom)

Einweg- und Brückengleichrichter mit Glättung:

- Kondensatorstrom = $i_{zu}$ um $I_L$ **nach unten verschoben**

---

![height:16cm](Bilder/120_Strom-Zeitverläufe.svg)

---

# Ladung des Glättungskondensators

- **Zugeführte Ladung während der Leitphase** $\Delta Q_{C,zu}$ (Fläche `1`, positiv)
- **Abgegebene Ladung während der Sperrphase** $\Delta Q_{C,ab}$ (Fläche `2`, negativ)

---

- $\Delta Q_{C,ab} \approx -I_L \cdot \Delta t_{sperr}$
- Stationär: $\Delta Q_{C,zu} = \left|\Delta Q_{C,ab}\right|$ ...Gleich große Flächen
- Kondensator-Strom-Mittelwert während einer Periode = 0

![height:8cm](Bilder/130_Ladungen.svg)

---

# Einschwingvorgang und stationärer Zustand

- Vor dem Anlegen der Netzspannung: Kondensator zuerst entladen ($u_C = 0\,V$)
- **Einschwingvorgang** → danach **stationärer Zustand** (Perioden wiederholen sich gleich)
- Erst stationär gilt: $\Delta Q_{C,zu} = \left|\Delta Q_{C,ab}\right|$

---

# Spannungsschwankung (Welligkeit)

$$\left|\Delta u_C\right| = \frac{1}{C} \cdot I_L \cdot \Delta t_{sperr}$$

Zahlen-Beispiel: $C = 470\,\mu F$, $I_L = 100\,\text{mA}$, $\Delta t_{sperr} = 7{,}5\,\text{ms}$ ergibt $\left|\Delta u_C\right| = \approx 1,6\,V$ (Simulation: 1,56 V)

Größere Welligkeit durch:

1. größeren **Laststrom**
1. kleinere**Kapazität**
1. **Einweggleichrichter** (längere Sperrphase)

---

# Ladungserhaltung im Knoten

- Pro Periode: $\Delta Q_{zu} = \Delta Q_L + \Delta Q_C$ (mit $\Delta Q_C = 0$ während der Gesamt-Periode)
- $\Delta Q_L = I_L \cdot T_{Periode}$
- Daraus erklärt sich die **große Stromspitze** von $i_{zu}$: Während der kurzen Leitphase muss $i_{zu}$ die gesamte Ladung für die Last liefern.

---

# Transformator-Ströme und Oberschwingungen

- Impulsförmige Stromspitzen in der Sekundärwicklung und auf der Netzseite

---

![height:16cm](Bilder/140_Trafostrom.svg)

---

- Die nicht-sinusförmigen Netzströme sind **Störungen im Stromnetz** = **Oberschwingungen**
- Abhilfe: Netz-Filter, **Power-Factor-Correction-Schaltungen (PFC)**

