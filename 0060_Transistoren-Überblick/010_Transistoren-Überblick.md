---
title: "Transistoren - Überblick"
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

# Transistoren - Überblick

Transistoren sind **aktive Halbleiter-Bauelemente**: Während Widerstände, Kondensatoren, Spulen und Dioden als Verbraucher bzw. speichernde Elemente zu den **passiven Bauelementen** gehören, kann ein Transistor eine elektrische Größe (Strom oder Spannung) "aktiv" steuern. Er kann damit **elektrische Signale verstärken** oder **als Schalter** arbeiten.

Ein Transistor hat **drei Anschlüsse**: Über einen dieser Anschlüsse (den **Steueranschluss**) wird der Stromfluss zwischen den beiden anderen Anschlüssen gesteuert.

# Einteilung der wichtigsten Transistor-Typen

Man unterscheidet drei wichtige Familien von Transistoren:

1. **Bipolar-Transistoren** (Bipolar Junction Transistor, **BJT**)
1. **MOSFETs** (Metal-Oxide-Semiconductor Field Effect Transistor, **MOS-FET**)
1. **Junction-FETs** (**JFET**, Sperrschicht-Feldeffekttransistor)

Die MOSFETs und die Junction-FETs gehören beide zur Familie der **Feldeffekttransistoren** (FET): Bei ihnen wird der Stromfluss im sogenannten **Kanal** über eine elektrische Spannung am Steueranschluss gesteuert (genauer: die Steuerung erfolgt nicht über eine Spannung, sondern über ein elektrisches Feld; eine Spannung ist nur das Ergebnis eines elektrischen Feldes). 

Bipolar-Transistoren und Feldeffekttransistoren unterscheiden sich vor allem darin, *wodurch* sie gesteuert werden: Bipolar-Transistoren werden über einen **Strom** gesteuert, Feldeffekttransistoren über eine **Spannung**.

| Familie | Typen | Anschlüsse | Gesteuert durch |
| --- | --- | --- | --- |
| Bipolar-Transistoren (BJT) | npn, pnp | Emitter, Basis, Kollektor | Basisstrom |
| MOSFETs | n-Kanal, p-Kanal | Source, Gate, Drain | Gate-Spannung |
| Junction-FETs (JFET) | n-Kanal, p-Kanal | Source, Gate, Drain | Gate-Spannung |

Bei allen Transistor-Gattungen gibt es zwei Typen. Beim Bipolar-Transistor gibt es den **npn-Transistor** und den **pnp-Transistor**. Bei den Feldeffekttransistoren entspricht dem der **n-Kanal-Typ** bzw. der **p-Kanal-Typ**. Das entspricht den verwendeten Dotierungen der Halbleiterschichten.

Die folgende Grafik zeigt die Einteilung der Feldeffekttransistoren (die auch unipolare Transistoren genannt werden) mit ihren Schaltsymbolen:

![](Bilder/100_FET-Typen-mit-Schaltbildern.svg){width=90%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:FET-Typen_(mit_Schaltbildern).svg), Zugriff am 07.12.2026, Public Domain

*Hinweis:* Es gibt weitere Begriffe, die aber im Alltag gar nicht oder eher selten verwendet werden:

- Überbegriffe für MOSFETs sind *IGFET* (Insulated Gate FET) oder *MISFET* (Metal-Insulator-Semiconductor Field Effect Transistor). 
- selbstleitende MOSFETs heißen *Depletion-Typ* (Verarmungstyp)
- selbstsperrende MOSFETs heißen *Enhancement-Typ* (Anreicherungstyp).

Die **beiden wichtigsten Typen** sind die **Bipolar-Transistoren** und die **selbstsperrenden MOSFETs**. JFETs kommen ziemlich selten zum Einsatz (ein Anwendungsfall ist der Einsatz als elektrisch einstellbarer Widerstand). Selbstleitende MOSFETs sind mir bisher in keiner praktischen Anwendung begegnet. Es werden im Unterricht daher nur diese beiden wichtigsten Typen behandelt.

# Bipolar-Transistoren (BJT)

Ein Bipolar-Transistor besteht aus **drei abwechselnd dotierten Halbleiterschichten**: Beim npn-Transistor liegt eine dünne, schwach dotierte p-Schicht (die Basis) zwischen zwei n-Schichten. Es bestehen also **zwei pn-Übergänge**, wie zwei Dioden, die in entgegengesetzte Richtungen zeigen.

Beim pnp-Transistor sind die Rollen von n- und p-dotierten Schichten vertauscht: eine sehr dünne n-Schicht befindet sich zwischen zwei p-Schichten (Emitter und Kollektor).

Die folgende Grafik zeigt den (stark vereinfachten) Schichtaufbau beider Typen im Vergleich:

![](Bilder/030_Aufbau-Bipolartransistor-npn-pnp.svg){width=70%}

Die drei Schichten und damit die drei Anschlüsse heißen:

1. **Emitter** (E): Die Schicht, die Ladungsträger in den Transistor "emittiert" (aussendet). Sie ist stark dotiert.
1. **Basis** (B): Die mittlere Schicht. Sie ist sehr dünn und schwach dotiert. Die Basis ist der Steueranschluss des Transistors.
1. **Kollektor** (C): Die Schicht, die die Ladungsträger "sammelt" (kollektiert).

*Hinweise*:

- Mit einem Diodentester (Multimeter) kann man diese beiden **pn-Übergänge testen**. Haben beide eine vernünftige Durchlassspannung (ca. 0,6 V bei Silizium) und sperren sie in die andere Richtung, ist der Transistor höchstwahrscheinlich in Ordnung.

- Aber: Ein Transistor ist kein Diodenpaar! Man kann auch nicht aus zwei Dioden einen Transistor bauen. Ein Transistor funktioniert nur dann, wenn die Basis-Schicht extrem dünn ist (µm- oder nm-Bereich).

- Das Bild oben legt nahe, dass Kollektor und Emitter vertauscht werden könnten. Tatsächlich ist das nicht der Fall, da der Aufbau **nicht** wie im Bild oben **völlig symmetrisch** ist.

## Schaltsymbole des Bipolar-Transistors

Schaltsymbol eines **npn-Transistors** und eines **pnp-Transistors** (Bipolartransistoren):

![](Bilder/010_Schaltsymbole-Bipolartransistor.svg){width=70%}

**Pfeil im Schaltsymbol:**

1. Wie bei allen anderen Transistorsymbolen (und beim Diodensymbol auch) zeigt der **Pfeil die Richtung eines pn-Übergangs** an. Beim npn-Typ weist der Pfeil von der Basis zum Emitter. Beim pnp-Typ weist der Pfeil vom Emitter zur Basis. Der Pfeil zeigt also immer von p nach n bzw. in die Durchlassrichtung des pn-Übergangs.
1. Beim Bipolar-Transistor zeigt der Pfeil den Basis-Emitter-Übergang an (der sich auch tatsächlich wie eine Diode verhält). Der **Pfeil zeigt also an, wo der Emitter** ist.

## Ströme und Ladungserhaltung

Die drei Ströme bei einem Bipolar-Transistor heißen Emitterstrom $i_E(t)$, Basisstrom $i_B(t)$ und Kollektorstrom $i_C(t)$.

![](Bilder/020_Ströme-Bipolartransistor.svg){width=70%}

Der Pfeil im Schaltsymbol zeigt die Durchlassrichtung des Basis-Emitter-Übergangs an. Damit zeigt er auch die tatsächliche Richtung des Basisstroms (und des Emitterstroms) an:

- Beim **npn-Typ** fließt der Basisstrom **in die Basis hinein**
- Beim **pnp-Typ** fließt der Basisstrom **aus der Basis heraus**.

Der Emitterstrom fließt ebenfalls in Richtung des Pfeils im Schaltsymbol: Er fließt beim npn-Typ **aus dem Emitter heraus** und beim pnp-Typ **in den Emitter hinein**.

Der Kollektorstrom ist bei normaler Anwendung eine "Fortsetzung" des Emitterstroms: Daher fließt er beim npn-Typ **in den Kollektor hinein** und beim pnp-Typ **aus dem Kollektor heraus**.

Der Basisstrom ist bei normaler Anwendung **viel kleiner** als die beiden anderen Ströme (und zwar um den Faktor 10 bis 1000 kleiner). Der Transistor wirkt nämlich wie ein **Stromverstärker**: Ein kleiner Basisstrom steuert einen großen Strom vom Kollektor zum Emitter (npn-Typ) bzw. vom Emitter zum Kollektor (pnp-Typ).

**Ladungserhaltung:** Jedes Elektron (Ladung), das bei einem Anschluss in den Transistor hineinfließt, muss auch wieder irgendwo herausfließen. Daher gilt zu jedem Zeitpunkt:

$$ i_E(t) = i_B(t) + i_C(t) $$

# MOSFETs

Der MOSFET ist der heute bei weitem am häufigsten verwendete Transistor, sowohl als Einzelbauteil (z.B. als Schalter für hohe Ströme) als auch Milliardenfach in integrierten Schaltungen (Prozessoren, Speicher). 

Aufbau eines **n-Kanal-MOSFETs**:

![](Bilder/060_Aufbau-n-Kanal-MOSFET.svg){width=60%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:N-Kanal-MOSFET_(Schema).svg), Zugriff am 07.12.2026, CC BY-SA 3.0

Die drei Anschlüsse heißen:

1. **Source** (S, engl. "Quelle"): Der Anschluss, an dem die Ladungsträger in den Kanal einströmen.
1. **Gate** (G, engl. "Tor", "Schleuse"): Der Steueranschluss.
1. **Drain** (D, engl. "Senke", "Abfluss"): Der Anschluss, an dem die Ladungsträger den Kanal wieder verlassen.

Tatsächlich gibt es einen vierten Anschluss, das **Substrat** (engl. **Bulk, B**). Das ist das Ausgangs-Halbleitermaterial, in dem dann beim Fertigungsprozess die anderen dotierten Bereiche erzeugt werden. 

*Hinweis (Woher kommen die Begriffe?):* Die Bezeichnungen stammen aus dem Englischen und folgen einer Wasser-Analogie: Ein leitfähiger **Kanal** zwischen Source und Drain entspricht einem Wasserlauf. Die **Source** ist die Quelle, also der Zufluss zum Kanal, und **Drain** ist die Senke bzw. der Abfluss. Bei uns gebräuchlich ist das Wort "Drainage" für die Entwässerung von Böden.

Beim **p-Kanal-MOSFET** sind die Dotierungen vertauscht: Source und Drain sind p-dotiert und liegen in einem n-dotierten Substrat. Die Stromrichtung im Kanal ist umgekehrt (von Source zu Drain).

## Schaltsymbole

Schaltsymbole von MOSFETs:

![](Bilder/070_Schaltsymbol-n-und-p-Kanal-MOSFET.svg){width=100%}

Bei Einzeltransistoren ist das **Substrat intern mit dem Source-Anschluss verbunden**. 

Bei integrierten Schaltungen mit oft Millionen oder gar Milliarden von Transistoren auf einem Chip ist das Substrat von n-Kanal-Transistoren mit GND verbunden und das Substrat von p-Kanal-Transistoren mit der positiven Versorgungsspannung. 

Weil das immer gleich ist, wird eine Verbindung des Substrats im Schaltplan bzw. im Schaltsymbol oft nicht gezeichnet.

### Vorausblick auf die Funktionsweise

Das als **Metall-Kontakt** ausgeführte Gate ist vom Halbleiter-Substrat durch eine **dünne Isolationsschicht aus Siliziumdioxid** getrennt. Daher der Name **Metal-Oxide-Semiconductor - MOS**. Über diese Isolationsschicht wirkt die Gate-Bulk-Spannung mit einem elektrischen Feld auf den Kanal - daher der Name **Feldeffekttransistor**. Da das Gate isoliert ist, fließt praktisch **kein Gate-Strom**: Der MOSFET ist spannungsgesteuert. Die Gate-Bulk-Spannung steuert den Strom durch den Kanal von Drain zu Source (bzw. von Source zu Drain).

Der **strichlierte (unterbrochene) Kanal** im Schaltsymbol bedeutet: Dieser MOSFET ist ein **Anreicherungstyp** (Enhancement-Typ, "selbstsperrend"). Bei einem Verarmungstyp (depletion-type) ist der Kanal im Schaltsymbol nicht strichliert, sondern eine durchgezogene Linie.

Ohne Gate-Bulk-Spannung sperrt der (hier ausschließlich behandelte) Enhancement-MOSFET. Erst eine Gate-Bulk-Spannung geeigneter Polarität "reichert" die Oberfläche unter dem Gate mit Ladungsträgern an und erzeugt so einen leitenden Kanal zwischen Source und Drain.

Der Pfeil am Substrat-Anschluss (**Bulk**, B) gibt - wieder wie beim Dioden-Symbol - die Durchlassrichtung des pn-Übergangs zwischen Substrat und Kanal an: Beim **n-Kanal-MOSFET zeigt er vom p-dotierten Substrat zum n-Kanal**, also auf den Kanal zu. Beim **p-Kanal-MOSFET zeigt er vom p-Kanal zum n-dotierten Substrat**. 

Den Kanal sieht man im Aufbau oben nicht. Er entsteht erst bei Anlegen einer Gate-Bulk-Spannung geeigneter Polarität.

Da das Substrat in den meisten Bauteilen intern mit dem Source-Anschluss verbunden ist, wird das Schaltsymbol oft nur mit drei Anschlüssen (S, G, D) gezeichnet. 

Man spricht auch fast immer von der **Gate-Source-Spannung und nicht von der Gate-Bulk-Spannung**, da Bulk und Source intern verbunden sind.

# Junction-FETs (JFET)

Der Junction-FET ist der "klassische" Feldeffekttransistor aus der Zeit vor dem MOSFET. Sein Aufbau ist einfacher: Der **Kanal** ist ein stabförmiges Stück n-dotierten (im Fall des n-Kanal-Typs) Halbleitermaterials, an dessen beiden Enden **Source** und **Drain** angeschlossen sind. Seitlich grenzen an den Kanal zwei p-dotierte Zonen, die das **Gate** bilden. 

Zwischen Gate und Kanal liegt also ein **pn-Übergang** - daher der Name "Junction"-FET (Junction = pn-Übergang).

Wird dieser pn-Übergang in Sperrrichtung betrieben, so breitet sich die Sperrschicht in den Kanal aus und schnürt ihn mehr oder weniger ein: Der Stromfluss zwischen Source und Drain wird also durch die **Gate-Spannung** gesteuert, ohne dass ein nennenswerter Gate-Strom fließt, da diese Spannung in Sperrrichtung zwischen Kanal und Gate liegt.

Aufbau eines **n-Kanal-JFETs**:

![](Bilder/090_Aufbau-n-Kanal-JFET.svg){width=80%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Scheme_of_n-junction_field-effect_transistor_de.svg), Zugriff am 07.12.2026, CC BY-SA 2.5

Beim **p-Kanal-JFET** ist der Kanal p-dotiert, die Gate-Zonen sind n-dotiert; alle Spannungen und Stromrichtungen sind entsprechend umgekehrt.

JFETs sind immer **Verarmungstypen** ("selbstleitend"): Ohne Gate-Spannung leitet der JFET, erst eine Gate-Spannung in Sperrrichtung "schnürt" den Kanal ab. 

Der Gate-pn-Übergang wird nie in Durchlassrichtung betrieben, da sonst ein Gate-Strom fließt.

## Schaltsymbole

Schaltsymbole von JFETs:

![](Bilder/080_Schaltsymbol-n-und-p-Kanal-JFET.svg){width=50%}

Auch beim JFET zeigt der **Pfeil im Schaltsymbol** die Durchlassrichtung des Gate-pn-Übergangs an: Beim n-Kanal-JFET zeigt er vom p-dotierten Gate-Anschluss zum n-Kanal hin, beim p-Kanal-JFET zeigt der Pfeil vom p-Kanal weg zum n-dotierten Gate.

# Stromfluss bei MOSFETs und JFETs

Da der Gate-Strom bei beiden Feldeffekttransistoren praktisch null ist, gilt:

$$i_G(t) = 0 \qquad \Rightarrow \qquad i_S(t) = i_D(t)$$

Der bei einem der beiden Hauptanschlüsse (Source, Drain) hineinfließende **Strom fließt durch den Kanal** und am anderen Anschluss wieder heraus.

**Hinweis:** Dass der Gate-Strom $i_G(t)=0$ ist, gilt nur für den stationären Betrieb. Beim MOSFET entspricht der Aufbau **zwischen Gate und Bulk einem Kondensator**. Lade- und Entladeströme fließen sehr wohl in das Gate oder aus dem Gate, **wenn sich die Gate-Bulk-Spannung ändert**.

# Praktische Anwendung

## Wichtigste Eigenschaften und Komplementärtypen

Bei **Bipolartransistoren sind die wichtigsten Eigenschaften**:

- maximaler Kollektorstrom $I_{C,max}$
- maximale Kollektor-Emitter-Spannung $U_{CE,max}$
- maximale Verlustleistung $P_{tot,max}$
- Stromverstärkungsfaktor $B$ (auch $\beta$ oder hFE genannt) ... wird erst später behandelt.

**Komplementärtypen** nennt man ein Paar aus einem npn-Transistor und einem pnp-Transistor, die bis auf diesen Typ identische oder zumindest sehr ähnliche Eigenschaften haben. Sie werden sehr oft gemeinsam in Schaltungen eingesetzt.

Bei **MOSFETs sind die wichtigsten Eigenschaften**:

- maximaler Drain-Strom $I_{D,max}$
- maximale Drain-Source-Spannung $U_{DS,max}$
- maximale Verlustleistung $P_{tot,max}$
- Drain-Source-Widerstand $R_{DS(on)}$ für Schalterbetrieb ...wird erst später behandelt.
- maximale Gate-Source-Spannung $U_{GS,max}$
- Gate-Source-Schwellen-Spannung $U_{GS(th)}$ ...wird erst später behandelt.
- Transconductance $g_m$ für Verstärkerbetrieb ...wird erst später behandelt.

Auch bei MOSFETs gibt es Komplementärtypen, die aus einem n-Kanal-MOSFET und einem p-Kanal-MOSFET bestehen.

## Gehäuseformen (Packages) und wichtige Vertreter

### Kleinsignaltransistoren

Bekanntester Kleinsignal-npn-Bipolartransistor im europäischen Raum: **BC 547B** -  45 V, 100 mA, 500 mW, hFE = 200

Der zum BC547B gehörende Komplementär-pnp-Typ ist der **BC 557B** -  45 V, 100 mA, 500 mW, hFE = 200.

Diese beiden Transistoren sind in einem **TO-92-Gehäuse** untergebracht (Zweites von links in der Abbildung unten, etwa 5 mm hoch):

![](Bilder/110_Transistor-packages.jpeg){width=80%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Transistorer_(cropped).jpg), Zugriff am 08.12.2026, Mister rf at English Wikipedia, CC BY-SA 3.0

Bei den MOSFETs gibt es auch Kleinsignaltypen in **TO-92-Gehäusen**. Ein Beispiel ist der **BS170** - n-Kanal, 60 V, 500 mA, 400 mW.

### SMD-Kleinsignal-Transistoren

Der BC847 und der BC857 im **SOT-23-Gehäuse** (erstes von links in der Abbildung oben, 2,9 mm x 1,6 mm) sind die SMD-Varianten der BC547B und BC557B.

## Leistungs-Transistoren

Der BD139 (npn) und der BD140 (pnp) sind bekannte Leistungs-Bipolartransistoren in **TO-126-Gehäusen** (drittes von links in der Abbildung oben, etwa 10 mm hoch) - 80 V, 1,5 A, 12,5 W, hFE = 40

Von Leistungstransistoren spricht man **ab etwa 1 W** Verlustleistung und sie werden oft **auf Kühlkörpern** betrieben.

Die nächstgrößeren Bauformen sind das TO-220-Gehäuse (z.B. IRFZ44N, n-Kanal-MOSFET, 55 V, 49 A, $R_{DS(on)} = 17,5 m\Omega$) und das TO-247-Gehäuse (z.B. IRFP460, n-Kanal-MOSFET, 500 V, 20 A, 300 W).

![](Bilder/130_TO-220_Front_Coloured.svg){width=40%}

Quelle: Inductiveload, Public domain, via [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:TO-220_Front_Coloured.svg), Zugriff am 08.12.2026

Das im vorherigen Bild rechts dargestellte TO-3-Gehäuse (z.B. 2N3055, npn-Bipolartransistor, 60 V, 15 A, 115 W) mit etwa 39 mm x 27 mm ist ein sehr altes Gehäuse, das heute kaum noch verwendet wird - eventuell noch in analogen Leistungsendstufen.

## SMD-Leistungstransistoren

Die SMD-Variante des TO-220-Gehäuses ist das **DPAK-Gehäuse** (auch TO-252, etwa 6,5 mm x 6,5 mm) (z.B. IRLR2905Z, n-Kanal-MOSFET, 55 V, 42 A, $R_{DS(on)} = 13,5 m\Omega$).

![](Bilder/120_Cisco_EPC3212_-_Advanced_Power_Electronics_9870GH-8781.jpeg)

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Cisco_EPC3212_-_Advanced_Power_Electronics_9870GH-8781.jpg), Zugriff am 08.12.2026. Raimond Spekking / CC BY-SA 4.0

Bei diesen Gehäusen erfolgt die **Kühlung** dadurch, dass sie mit einer großen Metall-Platte auf der Rückseite (Drain-Anschluss) direkt mit einer großen Kupferfläche auf der Platine verlötet sind, und die Wärme über andere Kupferflächen im Inneren der Leiterplatte abtransportiert wird. Die Leiterplatte ist daher auch eine Kühlfläche und muss entsprechend gut designed werden.

## ESD-Schutz

MOSFETs sind sehr empfindlich gegen elektrostatische Entladung (**ESD - Electrostatic discharge**). Daher werden sie oft in **ESD-Schutzverpackungen** geliefert. Tragen Sie einen **Einzel-MOSFET niemals ohne ESD-Schutz** herum. Ein BS170 ist bereits nach etwa 10 Schritten zerstört, wenn Sie ihn ohne besondere Vorkehrungen herumtragen.

Sobald Sie dieses Logo sehen, sollten Sie entsprechende Vorsichtsmaßnahmen treffen bzw. beurteilen können, wie kritisch die ESD-Gefahr tatsächlich ist:

![](Bilder/140_ESD_Protected.svg){width=30%}

Quelle: ANSI/ESD (Inductiveload), Public domain, via [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:ESD_(Protected).svg)

Integrierte Schaltungen (ICs) enthalten sehr viele MOSFETs. Um diese zu schützen, sind die Pins der ICs im Inneren des ICs immer mit **ESD-Schutzdioden** versehen. Der Eingang der Schutzdioden-Schaltung ist mit den Pins des ICs verbunden. Der Ausgang der Schutzdioden-Schaltung führt zu den empfindlichen MOSFETs:

![](Bilder/150_CMOS_4000_series_ESD_protection_Fairchild.png){width=40%}

Quelle: PA5CAL France, CC BY-SA 4.0, via [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:CMOS_4000_series_ESD_protection_Fairchild.png), Zugriff am 08.12.2026

**Funktionsweise:** Die beiden Dioden sorgen dafür, dass das Potenzial im Inneren des ICs nie mehr als 0,7 V unter GND oder über VCC liegen kann, wenn eine Entladung auf einen Pin erfolgt. Im Normalbetrieb sperren beide Dioden, da die Potenziale im Inneren des ICs immer zwischen GND und VCC liegen. Die Dioden sind also nur bei ESD-Ereignissen (oder anderen Überspannungen) leitend und begrenzen die Spannungen (man nennt sie daher auch "Clamping"-Dioden).


# Zusammenfassung: Vergleich der Transistor-Familien

| Eigenschaft | Bipolar (BJT) | MOSFET | JFET |
| --- | --- | --- | --- |
| Typen | npn, pnp | n-Kanal, p-Kanal | n-Kanal, p-Kanal |
| Anschlüsse | E, B, C | S, G, D | S, G, D |
| Gesteuert durch | Basisstrom | Gate-Spannung | Gate-Spannung |
| Eingangsverhalten | Basis-Emitter-Diode | Gate-Bulk-Kondensator | Gate-Kanal-Diode in Sperrrichtung |
| Typische Anwendung | Analoge Schaltungen, Kleinleistung | Schalter, digitale Schaltungen, Leistung | Eingangsstufen, hochohmige Schaltungen |
