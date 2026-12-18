---
title: "Widerstände, Kondensatoren und Spulen als elektronsiche Bauelemente"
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

---

# 1. Der Widerstand (Resistor)

## 1.1 Schaltsymbol

![](Bilder/010_Schaltsymbole-Widerstand.svg){width=60%}

## 1.2 Spannungs-Strom-Beziehung: Ohmsches Gesetz

Der Widerstand gehorcht dem **Ohmschen Gesetz**:

$$u_R = R \cdot i_R$$

wobei:

- $u_R$ = Spannung über dem Widerstand [V]
- $i_R$ = Strom durch den Widerstand [A]
- $R$ = Widerstandswert [$\Omega$] (Ohm)

**Interpretation**: Der Widerstand ist ein lineares Bauteil. Die Spannung ist direkt proportional zum Strom.

---

# 1.3 Einschub - Zählpfeilsysteme

Bei der Analyse von elektronischen Bauteilen ist die **Bezugsrichtung** für Spannungen und Ströme essentiell. Es gibt das Erzeuger-Zhälpfeil-System (EZS) und das Verbraucherzählpfeil-System (VZS):

- **Erzeugerzählsystem**: Spannung am und Strom durch das Bauteil zeigen in **entgegengesetzte Richtung**.

- **Verbraucherzählpfeil-System**: Spannung am und Strom durch das Bauteil zeigen in **gleiche Richtung**.

Das Verbraucherzählpfeilsystem **muss zwingend** bei passiven Bauelementen (Widerstand, Kondensator, Spulen, Dioden) verwendet werden. 

Das Erzeugerzählsystem wird meist bei Quellen verwendet (Batterien, Spannungsquellen, Stromquellen). Achtung: Quellen sind sehr oft nur Ersatz-Elemente für verbauchende Bauteile wie z.B. Dioden. Auch ein Akku, der gerade geladen wird, ist ein Verbraucher. In solchen Fällen kann auch für Quellen das Verbraucherzählpfeilsystem verwendet werden.

### 1.3.1 Positive und negative Spannungs, Stromwerte und Leistungswerte

- **Positive Spannung** ($U > 0$): Die Spannung liegt tatsächlich in Pfeilrichtung zwischen den Anschlüssen. Der Anschluss am Beginn des Pfeils hat ein höheres Potential als der Anschluss am Ende des Pfeils.
- **Positiver Strom** ($I > 0$): Der Strom fließt in Pfeilrichtung durch das Bauteil.
- **Negative Werte**: Geben an, dass die tatsächliche Richtung der Bezugsrichtung entgegengesetzt ist.

Die Beziehung $P = U \cdot I$ berechnet zwei verschiedene Dinge:

- Bei Verwendung des Erzeuger-Zählpfeilsystems wird die vom Bauteil erzeugte Leistung berechnet.
- Bei Verwendung des Verbraucher-Zählpfeilsystems wird die von dem Bauteil aufgenommene Leistung berechnet.
- Ist eine Leistung negativ (weil entweder Strom oder Spannung negativ sind), so beeutet das, dass sich die Leistungsrichung umdreht: Z.B. ist eine negative erzeugte Leistung tatächlich eine verbrauchte, aufgenommene Leistung. Umgekehrt ist eine negative verbrauchte Leistung eine tatsächlich erzeugte, abgegebene Leistung.

Hier folgt das **Übungsbeispiel 020_EZS-und-VZS.**

---

## 1.4 Bauformen und Bautypen von Widerständen

### 1.4.1 Bedrahtete Schichtwiderstände

Diese sind die klassischen Widerstände mit Anschlussdraht:

**Eigenschaften:**

- Spiralverzahnung auf Keramikträger mit Schicht (Dünnschicht oder Dickschicht)
- Toleranzen: typisch ±1%
- Leistungsbereich: 0,125 W bis 2 W, typisch: Der "Viertel-Watt-Widerstand" (0,25 W)
- Widerstandswert ist durch geeignete Materialwahl nur äußerst schwach temperaturabhängig (Temperaturkoeffizient: 50 ppm/K bis 200 ppm/K)

**Bauformen:**

- Zylinderbauform mit Anschlüssen an beiden Enden
- Farbcodierung zur Wertkennzeichnung möglich

![](Bilder/030_960px-Metallschichtwiderstand.jpeg){width=40%}

### 1.4.2 SMD-Widerstände (Surface Mount Devices)

Oberflächenmontierbare Widerstände für moderne Leiterplatten:

**Eigenschaften:**

- Sehr klein (z.B. 0603, 0805, 1206, 1210)
- Bauform 0603: 1,6 mm × 0,8 mm
- Bauform 0805: 2,0 mm × 1,25 mm
- Flache, rechteckige Form mit metallischen Anschlüssen
- Toleranzen: 1% bis 5%
- Leistung: 0,1 W bis 1 W (je nach Bauform)

**Vorteile:**

- Platzbedarf minimal
- Einfache Automated Assembly
- Hohe Fertigungsdichte

![](Bilder/040_Smd_rezistory_i_spi4ka.jpg){width=50%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Smd_rezistory_i_spi4ka.jpg) (CC BY-SA 3.0)


### 1.4.3 Leistungswiderstände

Für hohe Verlustleistung ausgelegt (typisch ab 5 W):

**Eigenschaften:**

- Großes, massives Gehäuse aus Keramik oder Metall
- Oft mit Kühlfahne oder Befestigungsloch
- Thermischer Kontakt zur Leiterplatte
- Leistungsbereich: 5 W bis 100 W und mehr
- Beispiel: 10 W Widerstand

**Material und Konstruktion:**

- Wireldraht (Wirewound) auf Keramikzylinder
- Sehr niedrige Toleranzen möglich
- Niedriger Temperaturkoeffizient

![](Bilder/070_Arcol_High_Power_Resistor.jpg){width=50%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Arcol_High_Power_Resistor.jpg) (CC BY-SA 3.0)


### 1.4.4 Trimm-Potentiometer

Justierbare Widerstände für Feinjustierung während Herstellung/Service:

![](Bilder/060_Trimmer.jpg){width=20%}

Quelle: [Reichelt](https://www.reichelt.de/de/de/shop/produkt/trimmpotentiometer_470_kohm_linear-232403), letzter Zugriff am 19.08.2026

![](Bilder/065_Trimmpotentiometer-www.megatron.de.png){width=25%}

Quelle: [Megatron](https://www.megatron.de/), Gefunden über Google-Image-Suche am 01.09.2026


**Eigenschaften:**

- Verstellbar mit Schraubendreher
- Kleinbauform (z.B. 3/8" oder 15 mm)
- Spannungsteiler-Funktion möglich
- Toleranzen vor Justierung: ±20%
- Nach Justierung: ±5% möglich
- Leistung: typisch 0,5 W

**Anwendungen:**

- Offsetabgleich in Operationsverstärkern
- Schwellwerteinstellung
- Kalibration von Messinstrumenten

### 1.4.5 Potentiometer (Stellwiderstände)

Größere, von Hand verstellbare Widerstände:

**Eigenschaften:**

- Größer als Trimm-Potentiometer
- Mechanisch stabiler und abriebfester als Trimmer
- Leistung: 0,5 W bis 2 W
- Auflösung: gut, aber nicht stufenlos linear
- Toleranz: ±10% bis ±20%

**Anwendung:**

- Lautstärkeregelung (logarithische Potentiometer)
- Helligkeitsregelung
- Manuelle Steuerung in Geräten
- Spannungsteiler

![](Bilder/080_Potentiometer.jpg){width=30%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Potentiometer.jpg) (CC BY-SA 3.0)

## 1.5 Kenngrößen für die Dimensionierung

Die beiden wichtigsten Kenngrößen bei der Dimensionierung von Widerständen sind:

- Der **Widerstandswert** R (Ohm-Wert)
- Die maximal zulässige **Verlustleistung** $P_{max}$ (Watt)

Daneben gibt es noch:

- Die Toleranz (Genauigkeit des Nominalwertes) in Prozent.
- Den Temperaturkoeffizienten (ppm/K), der angibt, wie stark sich der Widerstandswert mit der Temperatur ändert. Durch die Wahl geeigneter Materialien kann dieser Wert sehr klein gehalten werden. Im Gegensatz zu Kupferdrähten ändert sich der Widerstandswert von Widerständen nur sehr wenig mit der Temperatur. Typische Werte: 50 ppm/K bis 200 ppm/K.

**Anmerkungen:**

- Ein 1/4 W Widerstand an U = 5V: $P = \frac {U^2} {R}$ → $R_{min} = \frac{(5 V)^2}{ (0,25 W) } = 100 \Omega$. Kleinere Widerstände würden an 5V bereits überhitzen.
- Bei Überschreitung von $P_{max}$ verkohlt oder schmilzt das Bauteil

---

# 2. Der Kondensator (Capacitor)

## 2.1 Schaltsymbol

![](Bilder/090_Kondensator-Symbole.svg){width=40%}

## 2.2 Spannungs-Strom-Beziehung

Der Kondensator speichert elektrische Ladung und verhält sich wie eine **ideale Spannungsquelle, deren Spannung sich jedoch langsam durch den Strom ändert**:

$$\Delta u_C = \frac{1}{C} \cdot i_C \cdot \Delta t$$

wobei:

- $\Delta u_C$ = Spannungs**änderung** über dem Kondensator [V] während der Zeitspanne $\Delta t$
- $C$ = Kapazität [F] (Farad)
- $i_C$ = Strom durch den Kondensator [A]
- $\Delta t$ = Zeitintervall [s]

Außerdem ist die Beziehung zwischen Strom und Ladung:

- $i_C \cdot \Delta t = \Delta Q$ = Ladungsänderung [C] (Coulomb)

**Kontinuierliche Form:**

$$ u_C = \frac{1}{C} \int i_C dt$$

**Interpretation:**

- Der Strom kann sich sprungartig ändern, aber die Spannung ändert sich nur "langsam" (kontinuierlich). **Spannungssprünge sind nicht möglich**.
- Die Spannung ändert sich nur bei Stromfluss.
- Im **DC-Gleichgewicht** (i_C = 0) ist die Spannung konstant
- Ein Kondensator **leitet keinen Gleichstrom**, wirkt aber für **Wechselströme leitend**

An dieser Stelle folgt die **Übungsaufgabe 030_Kondensator-Spannung-und-Strom**.

## 2.3 Bauformen und Bautypen

### 2.3.1 Keramik-Kondensatoren

Die am häufigsten verwendete Bauart, bestechend durch geringe Kosten:

**Struktur:**

- Keramisches Dielektrikum (z.B. $BaTiO_3$ )
- Möglichst dünne Dielektrikumschicht für hohe Kapazitätsdichte
- Mehrlagige Struktur: Keramik mit aufgedampften Metallschichten

![](Bilder/100_Ceramic_capacitors.jpg){width=80%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Ceramic_capacitors.jpg) (CC BY-SA 3.0)

![](Bilder/110_SMD_capacitor.jpg){width=30%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:SMD_capacitor.jpg) (CC BY-SA 3.0)

**Eigenschaften:**

- Kapazitäten: 1 pF bis typisch 1 µF
- Spannungen: 6,3 V bis 1000 V
- Sehr kleine Bauform (0402, 0603, 0805, 1206)
- **Vorteil:** Niedrige Kosten, robuste Bauweise
- **Nachteil:** Begrenzte Kapazitätswerte pro Bauform

### 2.3.2 Folien-Kondensatoren

Hochwertige Kondensatoren mit organischem Dielektrikum:

**Aufbau:**

- Dünne Kunststofffolien (z.B. Polypropylen, Polyester)
- Zwei Metallisierungen auf den Folien als Elektroden
- Aufgewickelt zu einem Zylinder
- Kunststoffgehäuse mit Anschlüssen

![](Bilder/120_Nedap_ESD1_-_power_supply_board_1_-_WIMA_FKP_1-91667.jpg){width=40%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Nedap_ESD1_-_power_supply_board_1_-_WIMA_FKP_1-91667.jpg) (CC BY-SA 4.0)

**Eigenschaften:**

- Kapazitäten: 100 nF bis 10 µF
- Spannungen: 16 V bis 2000 V
- Gute Hochfrequenzeigenschaften
- Zuverlässig und langlebig
- **Vorteil:** Hohe Qualität, stabile Kapazität, gute für Hochfrequenz
- **Nachteil:** Größer und teurer als Keramik

### 2.3.3 Elektrolyt-Kondensatoren (Elkos)

Hochkapazitive Kondensatoren für große Kapazitätswerte:

**Aufbau:**

- Aluminium-Elektrolyt-Kondensator: Aluminiumfolie mit aufgebrannter $Al_{2}O_{3}$ -Schicht (Oxid-Dielektrikum, sehr dünn!)
- Flüssiger oder trockener Elektrolyt als Gegenelektrode
- Zweite Aluminiumfolie oben
- Aufgewickelt im Aluminiumbecher

![](Bilder/130_V-Chip-Elkos.png){width=40%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:V-Chip-Elkos.png) (CC BY-SA 3.0)

**Eigenschaften:**

- Kapazitäten: 1 µF bis typisch mehrere tausend µF (sehr hohe Werte!)
- Spannungen: 6,3 V bis 550 V
- Große physische Größe für gegebene Kapazität
- Polarisiert: **Plus und Minus Anschluss beachten!**
- Umgekehrte Polung führt zu Kurzschluss → Bauteil wird heiß und explodiert
- Leckstrom: ca. 10-100 µA (kein perfektes Dielektrikum)
- Innenwiderstand und Induktivität nicht zu vernachlässigen
- Alterung: Die Kapazität nimmt mit der Zeit ab, besonders bei hohen Temperaturen. Dieses Austrocknen des Elektrolyten ist die Hauptursache für die begrenzte Lebensdauer von Netzteilen.

**Bedeutung der Polung:**

- Der **Pluspol** muss an das **höhere Potential** angeschlossen werden
- Der **Minuspol** muss an das **niedrigere Potential** angeschlossen werden
- Bei Verpolung wird das schützende Oxid-Dielektrikum zerstört
- Der Elektrolyt führt Strom → Wärmeerzeugung → Druckaufbau → **Explosion möglich**

**Erkennungshilfen:**

- Auf dem Gehäuse: Markierungsleiste auf der Minusseite (bei SMD und bedrahtet).

### 2.3.4 Tantal-Kondensatoren

Premium-Elektrolyt-Kondensatoren mit höherer Kapazitätsdichte:

**Aufbau:**

- Tantalmetall-Pellet als Anode
- Oxidschicht als Dielektrikum ( $Ta_{2}O_{5}$ )
- Elektrolyt mit Manganoxid ( $MnO_{2}$ )
- Silber-Kathode

![](Bilder/140_Tantalum_capacitor.JPG){width=25%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Tantalum_capacitor.JPG) (CC BY-SA 3.0)


![](Bilder/150_Cms_tantalum_capacitor.jpeg){width=25%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Cms_tantalum_capacitor.jpeg) (public domain)

**Eigenschaften:**

- Kapazitäten: 10 µF bis 1000 µF (pro Bauform sehr hohe Dichte)
- Spannungen: 4 V bis 125 V (typisch)
- Sehr kleine Bauform (0805, 1206, 1210, 1812, 2220)
- Polarisiert: **Polung beachten** (rot/schwarzer Strich markiert Minus)
- Innenwiderstand: Sehr niedrig (gutes für Hochfrequenz-Entkopplung)
- Leckstrom: Höher als bei Alkali-Elkos, aber niedriger als frühere Typen
- **Vorteil:** Extrem hohe Kapazitätsdichte, stabiler über Temperatur als Keramik
- **Vorteil:** Alterungsbeständiger als Aluminium-Elektrolyt-Kondensatoren
- **Nachteil:** Teurer, etwas weniger robust gegen Überspannung, empfindlich gegen Verpolung

## 2.4 Kenngrößen für die Dimensionierung

Die beiden wichtigsten Kenngrößen bei der Dimensionierung von Kondensatoren sind:

- Die **Kapazität** C (Farad-Wert)
- Die maximal zulässige **Betriebsspannung** $U_{rated}$
- max. zulässige Temperatur bei Elektrolyt-Kondensatoren (typisch 85°C oder 105°C)

Daneben gibt es noch:

- Toleranz (Genauigkeit des Nominalwertes) in Prozent.
- Äquivalenter Serienwiderstand (ESR) in Ohm, der den Innenwiderstand des Kondensators beschreibt. Dieser Wert ist besonders bei Hochfrequenzanwendungen und bei Kondensatoren in Schaltnetzteilen wichtig, da er die Wärmeentwicklung beeinflusst
- Erlaubter Ripple-Strom (Wechselstromanteil), der den Kondensator über den ESR erwärmt und die Lebensdauer beeinflusst.

**Lebensdauer:**

- Elektrolytkondensatoren haben eine im Voraus berechenbare Lebensdauer. Sie verkürzt sich mit Temperatur. Faustregel: Die Lebensdauer halbiert sich pro zusätzlichen +10°C. Verwenden Sie immer Kondensatoren mit hoher maximaler Temperatur, diese sind langlebiger.
- Einer der Hauptgründe für kaputte Netzteile ist die Alterung von Elektrolytkondensatoren. Sie "trocknen aus" und verlieren mit der Zeit ihre Kapazität. Tantal-Kondensatoren sind wesentlich langlebiger, aber teurer.

---

# 3. Die Spule (Induktivität, inductor)

## 3.1 Schaltsymbol

![](Bilder/160_Schaltsymbole_Spule.svg){width=10%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Spule.svg) (public domain)

## 3.2 Spannungs-Strom-Beziehung

Die Spule speichert Energie im Magnetfeld und verhält sich wie eine **ideale Stromquelle, deren Strom sich jedoch langsam durch die Spannung ändert**:

$$\Delta i_L = \frac{1}{L} \cdot u_L \cdot \Delta t$$

wobei:

- $\Delta i_L$ = Stromänderung durch die Spule während der Zeitspanne $\Delta t$ [A]
- $L$ = Induktivität [H] (Henry)
- $u_L$ = Spannung über der Spule [V]
- $\Delta t$ = Zeitintervall [s]
- $u_L \cdot \Delta t = \Delta \Psi$ = Änderung des magnetischen Flusses (linkage)

**Kontinuierliche Form:**

$$ i_L = \frac{1}{L} \int u_L dt$$

**Interpretation:**

- Die Spannung kann sich sprungartig ändern, aber der Strom ändert sich nur **kontinuierlich** (langsam). **Stromsprünge sind nicht möglich**. 
- Selbst beim Abschalten mit einem Schalter fließt Strom über einen Funken weiter, bis der Funken verslischt.
- Der Strom ändert sich nur bei Spannungsabfall an der Spule.
- Im **DC-Gleichgewicht** (u_L = 0) ist der Strom konstant!

## 3.3 Bauformen und Bautypen

### 3.3.1 SMD-Ferritkern-Spulen

Hochfrequente Drosselspulen auf modernen Leiterplatten:

**Aufbau:**

- Kupferwicklung auf Ferrit-Pulverkern
- Häufig: Ferroxcube oder ähnliche Materialien
- Verschlossenes Keramik- oder Kunststoffgehäuse
- Sehr geringe Bauhöhe

**Typische Baugrößen und Induktivitäten:**

| Baugröße | Typische L-Werte |
| --- | --- |
| 0603 | 10 nH bis 100 nH |
| 0805 | 10 nH bis 1 µH |
| 1210 | 100 nH bis 10 µH |
| 1812 | 1 µH bis 100 µH |

![](Bilder/170_SMD_Ferrite_beads_and_Capicators_-_Filter_bank.jpg){width=40%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:SMD_Ferrite_beads_and_Capicators_-_Filter_bank.jpg) (CC BY-SA 4.0)


### 3.3.2 Spulen mit Ferritkern (bedrahtet und SMD)

Induktivitäten zur Entstörung und in Schaltreglern:

**Aufbau:**

- Kupferdraht oder Flachband um Ferritstab oder -ring aufgewickelt
- Offene oder halboffene Kerngeometrie
- Bedrahtete Version mit Anschlüssen, SMD-Version flach

![](Bilder/180_DOV-1X_-_Philips_3H1_RM_cores_on_printed_circuit_board-9804.jpg){width=75%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:DOV-1X_-_Philips_3H1_RM_cores_on_printed_circuit_board-9804.jpg) (CC BY-SA 4.0)

**Charakteristiken:**

- Induktivitäten: 1 µH bis 10 mH
- Ströme bis 10 A (je nach Bauform)
- Verwendung in DC/DC-Wandlern, Filtern, Entstörfiltern

## 3.4 Kenngrößen für die Dimensionierung

Die beiden wichtigsten Kenngrößen bei der Dimensionierung von Spulen sind:

- Die **Induktivität** L (Henry-Wert)
- Der maximal zulässige **Betriebsstrom** I_max (Ampere-Wert)

Daneben gibt es noch:

- Den **DC-Widerstand** R_dc (Ohm-Wert), der die ohmschen Verluste in der Wicklung beschreibt. Man berücksichtigt ihn als Serienwiderstand zur ansonsten idealen Spule.
- Im Kern gibt es verschiedene Arten von **Kern-Verlusten** (Hystereseverluste, Wirbelstromverluste - nur bei Eisenkernen). Diese sind nicht so einfach zu berechnen.

An dieser Stelle folgt die **Übungsaufgabe 040_Spule-Strom-und-Spannung**.
