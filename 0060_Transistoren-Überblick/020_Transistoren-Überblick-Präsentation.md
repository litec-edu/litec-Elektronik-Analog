---
marp: true
theme: gaia
paginate: true
math: katex
lang: de
title: "Transistoren Überblick"
---

# Transistoren – Überblick

**Wolfgang Zukrigl**

7. Dezember 2026

---

# Was ist ein Transistor?

- Transistoren sind **aktive Halbleiter-Bauelemente**
- Widerstände, Kondensatoren, Spulen, Dioden = **passive Bauelemente**
- Ein Transistor kann eine elektrische Größe (Strom oder Spannung) **"aktiv" steuern**
- Er kann **elektrische Signale verstärken** oder **als Schalter** arbeiten
- Ein Transistor hat **drei Anschlüsse**: Über den **Steueranschluss** wird der Stromfluss zwischen den beiden anderen Anschlüssen gesteuert

---

# Einteilung der wichtigsten Transistor-Typen

1. **Bipolar-Transistoren** (**BJT**) — gesteuert durch **Strom** (Basisstrom)
1. **MOSFETs** — gesteuert durch **Spannung** (Gate-Spannung)
1. **Junction-FETs** (**JFET**) — gesteuert durch **Spannung** (Gate-Spannung)

---

- MOSFETs und Junction-FETs = **Feldeffekttransistoren** (**FET**)
    - Stromfluss im **Kanal** wird über ein elektrisches Feld gesteuert
- Bei jeder Familie gibt es **zwei Typen**: **npn / pnp** bzw. **n-Kanal / p-Kanal**

---

# Übersicht

| Familie | Typen | Anschlüsse | Gesteuert durch |
| --- | --- | --- | --- |
| **Bipolar-Transistoren (BJT)** | npn, pnp | Emitter, Basis, Kollektor | **Basisstrom** |
| **MOSFETs** | n-Kanal, p-Kanal | Source, Gate, Drain | **Gate-Spannung** |
| **Junction-FETs (JFET)** | n-Kanal, p-Kanal | Source, Gate, Drain | **Gate-Spannung** |

---

- Die **beiden wichtigsten Typen** in der Praxis: **Bipolar-Transistoren** und **selbstsperrende MOSFETs**
- JFETs selten (z. B. einstellbarer Widerstand)

---

# Feldeffekttransistoren — Einteilung

![width:27cm](Bilder/100_FET-Typen-mit-Schaltbildern.svg)

---

# Bipolar-Transistor — Aufbau

- **Drei abwechselnd dotierte Halbleiterschichten** → **zwei pn-Übergänge**.  npn- und pnp-Typ -  Abfolge der Schichten.
- Basis ist sehr dünn (µm bis nm)

![width:12cm](Bilder/030_Aufbau-Bipolartransistor-npn-pnp.svg)

---

# Emitter, Basis, Kollektor

- **Emitter (E):** schickt die Ladungsträger in den Transistor 
- **Basis (B):** mittlere Schicht — **sehr dünn** — **Steueranschluss**
- **Kollektor (C):** sammelt die Ladungsträger

- Mit dem **Diodentester** prüfbar (beide pn-Übergänge, ca. 0,6 V Durchlassspannung)
- Aber: Ein Transistor ist **kein Diodenpaar**, und der Aufbau ist **nicht symmetrisch** → E und C sind **nicht vertauschbar**

---

# Schaltsymbole des Bipolar-Transistors

![width:14cm](Bilder/010_Schaltsymbole-Bipolartransistor.svg)

- Der **Pfeil zeigt die Richtung des pn-Übergangs** an (immer von p nach n, in Durchlassrichtung)
- Er zeigt den **Basis-Emitter-Übergang** an → **der Pfeil zeigt, wo der Emitter ist**

---

# Ströme beim Bipolar-Transistor

![height:5,5cm](Bilder/020_Ströme-Bipolartransistor.svg)

- npn: $i_B$ fließt **in die Basis**, $i_C$ **in den Kollektor**, $i_E$ **aus dem Emitter** heraus
- pnp: alle Stromrichtungen **umgekehrt**
- Der **Basisstrom** ist **viel kleiner** als die anderen Ströme (Faktor 10 bis 1000)

---

# Stromverstärker und Ladungserhaltung

- Der Transistor wirkt wie ein **Stromverstärker**:
    - ein kleiner **Basisstrom** steuert einen großen Strom vom Kollektor zum Emitter (npn) bzw. umgekehrt (pnp)

**Ladungserhaltung:** Was bei einem Anschluss hineinfließt, muss woanders wieder herausfließen:

$$i_E(t) = i_B(t) + i_C(t)$$

---

# MOSFET — Aufbau (n-Kanal)

![height:6cm](Bilder/060_Aufbau-n-Kanal-MOSFET.svg)

- Zsichen **Source (S)** und **Drain (D)** entsteht ein steuerbarer Kanal.
- **Gate (G):** **Steueranschluss**
- **Substrat (Bulk, B):** vierter Anschluss (Ausgangs-Halbleitermaterial).

---

# MOSFET — Funktionsweise (Vorausblick)

- **MOS** beschreibt den Aufbau: Metallisches Gate - Oxid (Isolierung) - Halbleiter (Semiconductor)
- Die Gate-Bulk-Spannung steuert durch das **elektrische Feld** den Strom im Kanal → **Feldeffekttransistor**

--- 

- Das Gate ist isoliert → **praktisch kein Gate-Strom** → der MOSFET ist **spannungsgesteuert**
- Erst eine Gate-Bulk-Spannung geeigneter Polarität **erzeugt einen leitenden Kanal**

---

# Schaltsymbole MOSFET

![width:20cm](Bilder/070_Schaltsymbol-n-und-p-Kanal-MOSFET.svg)

- **Strichlierter Kanal** im Symbol = **Anreicherungstyp** ("selbstsperrend"); ohne Steuer-Spannung ist der Kanal unterbrochen.
- **Pfeil am Substrat-Anschluss (Bulk):** Durchlassrichtung des pn-Übergangs zwischen **Substrat und Kanal**

---

- Bei Einzeltransistoren ist das **Substrat intern mit Source verbunden** → Symbol meist mit **drei Anschlüssen** (S, G, D)

---

# Junction-FET (JFET) — Aufbau

![height:5cm](Bilder/090_Aufbau-n-Kanal-JFET.svg)

- Zwischen Gate und Kanal liegt ein **pn-Übergang** → "Junction"-FET
- pn-Übergang in **Sperrrichtung** → die **Sperrschicht** schnürt den Kanal mehr oder weniger ein
- Steuerung durch die **Gate-Spannung** — **ohne nennenswerten Gate-Strom**

---

# JFET — Eigenschaften und Schaltsymbole

![width:10cm](Bilder/080_Schaltsymbol-n-und-p-Kanal-JFET.svg)

- JFETs sind **immer selbstleitend** erst eine Spannung in Sperrrichtung "schnürt" den Kanal ab
- Der Gate-pn-Übergang **nie in Durchlassrichtung**  
- **Pfeil im Schaltsymbol:** Durchlassrichtung p-Gate zu n-Kanal

---

# Stromfluss bei MOSFETs und JFETs

- Der Gate-Strom ist bei beiden **praktisch null**:

$$i_G(t) = 0 \qquad \Rightarrow \qquad i_S(t) = i_D(t)$$

- Der Strom fließt durch den **Kanal** und am anderen Hauptanschluss wieder heraus
- **Hinweis:** Gate und Bulk bilden einen **Kondensator** — bei **Änderung der Gate-Spannung** fließen sehr wohl Lade- und Entladeströme

---

# Wichtigste Eigenschaften - Bipolartransistoren

- maximaler Kollektorstrom $I_{C,max}$
- maximale Kollektor-Emitter-Spannung $U_{CE,max}$
- maximale Verlustleistung $P_{tot,max}$

später behandelt:

- Stromverstärkungsfaktor $B$ (hFE)

---

# Wichtige Eigenschaften - MOSFETs

- maximaler Drain-Strom $I_{D,max}$
- maximale Drain-Source-Spannung $U_{DS,max}$
- maximale Verlustleistung $P_{tot,max}$
- maximale Gate-Source-Spannung $U_{GS,max}$

---

später behandelt:

- $R_{DS(on)}$ Drain-Source-Widerstand für Schalterbetrieb
- Gate-Source-Schwellen-Spannung $U_{GS(th)}$
- Transconductance $g_m$ für Verstärkerbetrieb

---

# Komplementärtypen

Komplementärtypen sind ein Paar aus 

- npn und pnp bzw. 
- n-Kanal und p-Kanal 

mit ansonsten (nahezu) **identischen Eigenschaften**

---

# Gehäuseformen - SOT-23, TO-92, TO-126, TO-3

![height:10cm](Bilder/110_Transistor-packages.jpeg)

---

# Gehäuseformen - TO-220, DPAK (TO-252)

![width:6cm](Bilder/130_TO-220_Front_Coloured.svg)

![width:6cm](Bilder/120_Cisco_EPC3212_-_Advanced_Power_Electronics_9870GH-8781.jpeg)

---

# Kleinsignaltransistoren

- **BC 547B** (npn) und **BC 557B** (pnp): TO-92-Gehäuse — 45 V, 100 mA, 500 mW, hFE = 200
- SMD-Varianten: **BC847 / BC857** (SOT-23)
- Kleinsignal-**MOSFET**: z. B. **BS170** (TO-92) — 60 V, 500 mA

---

# Leistungstransistoren

Ab ca. 1 W Verlustleistung: oft Betrieb **auf Kühlkörpern**

- **BD139 / BD140** (npn/pnp) im TO-126-Gehäuse — 80 V, 1,5 A, 12,5 W
- **TO-220:** z. B. **IRFZ44N** (n-Kanal-MOSFET) — 55 V, 49 A
- **TO-247:** z. B. IRFP460 (n-Kanal-MOSFET) — 500 V, 20 A, 300 W
- **TO-3** (alt, heute kaum verwendet): z. B. 2N3055

---

# SMD-Leistungstransistoren

- **DPAK** (TO-252): SMD-Variante des TO-220 — z. B. **IRLR2905Z** (55 V, 42 A)
- **Kühlung** über die Kupferflächen der Leiterplatte (Metall-Platte auf der Rückseite)

---

# ESD-Schutz

![width:7cm](Bilder/140_ESD_Protected.svg)

- MOSFETs sind sehr **empfindlich gegen elektrostatische Entladung (ESD)**
- Einzelne MOSFETs **niemals ohne ESD-Schutz** herumtragen — ein BS170 ist nach etwa 10 Schritten ohne Vorkehrungen zerstört

---

# ESD-Schutzdioden in ICs

![height:7cm](Bilder/150_CMOS_4000_series_ESD_protection_Fairchild.png)

- **ESD-Schutzdioden** im Inneren von ICs
- Potenzial im IC immer zwischen **GND − 0,7 V** und **VCC + 0,7 V**
- Im **Normalbetrieb** sperren beide Dioden

---

# Zusammenfassung: Vergleich der Transistor-Familien

| Eigenschaft | Bipolar (BJT) | MOSFET | JFET |
| --- | --- | --- | --- |
| Typen | npn, pnp | n-Kanal, p-Kanal | n-Kanal, p-Kanal |
| Anschlüsse | E, B, C | S, G, D | S, G, D |
| Gesteuert durch | **Basisstrom** | **Gate-Spannung** | **Gate-Spannung** |

---

| Eigenschaft | Bipolar (BJT) | MOSFET | JFET |
| --- | --- | --- | --- |
| Eingangsverhalten | Basis-Emitter-Diode | Gate-Bulk-Kondensator | Gate-Kanal-Diode in Sperrrichtung |
| Typische Anwendung | Analoge Schaltungen, Kleinleistung | Schalter, digitale Schaltungen, Leistung | Eingangsstufen, hochohmige Schaltungen |
