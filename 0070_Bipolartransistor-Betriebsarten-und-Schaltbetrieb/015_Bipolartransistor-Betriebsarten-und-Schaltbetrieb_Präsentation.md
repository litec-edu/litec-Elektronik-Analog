---
marp: true
theme: gaia
paginate: true
math: katex
lang: de
title: "Bipolartransistor – Betriebsarten und Schaltbetrieb"
---

# Bipolartransistor – Betriebsarten und Schaltbetrieb

**Wolfgang Zukrigl**

7. Dezember 2026

---

# Grundlegendes Verhalten

- Transistoren werden entweder als **Verstärker** oder als **Schalter** eingesetzt

---

- **Eingangsseite** (Steuerstromseite): Signal-Spannungsquelle erzeugt den **Basisstrom** $i_B(t)$
- Der Basisstrom steuert, wie viel **Kollektorstrom** $i_C(t)$ auf der **Ausgangsseite** (Laststromseite) fließt

![width:16cm](Bilder/010_Ein-und-Ausgangsseite.svg)

---

# Ein- und Ausgangsseite — Hinweise

- Beim **Transistor als Schalter** ist der Emitterwiderstand $R_E$ **nie vorhanden** — nur beim Verstärkerbetrieb kann er zur Gegenkopplung sinnvoll sein
- Der Emitterstrom $i_E(t)$ spielt nur mit $R_E$ eine Rolle: Ohne $R_E$ fließt $i_E(t)$ durch **kein Bauteil** → kein Spannungsabfall, für keine Berechnung benötigt
- Unterhalb des Transistors gilt: $i_E(t) = i_B(t) + i_C(t)$
- Im Knoten unterhalb teilt sich $i_E$ wieder in $i_B$ und $i_C$ auf.

---

# Basis-Emitter-Diode

- Die **Basis-Emitter-Strecke** verhält sich wie eine **Diode** (einfacher pn-Übergang)
- Sie kann im **Sperrbetrieb** oder im **Durchlassbetrieb** sein
- Im Durchlassbetrieb fallen $U_{BE} \approx 0{,}7\,V$ ab

---

# Betriebsarten des Transistors

- Es gibt **vier Betriebsarten**, davon sind **drei für die Praxis wichtig**:
    1. **Sperrbetrieb**
    1. **aktiver Betrieb**
    1. **Sättigungsbetrieb**
- Die vierte Betriebsart ist der **Invers-Betrieb** (in der Praxis unwichtig)
- Beim Schaltbetrieb wird der Transistor **zwischen Sperr- und Sättigungsbetrieb** hin und hergeschaltet

---

# Sperrbetrieb

- Basis-Emitter-Diode: $U_{BE} < 0{,}7\,V$ $\Rightarrow$ **Steuerstrom** $I_B \approx 0$
- Kollektor-Emitter-Strecke **wie ein offener Kontakt**: $I_C \approx 0\,A$

![height:9cm](Bilder/020_Sperrbetrieb.svg)

---

# Aktiver Betrieb

- "kleine" Basisströme: $U_{BE} \approx 0{,}7\,V$
- Der Basisstrom bewirkt, dass **auch auf der Ausgangsseite ein Kollektorstrom $I_C$** fließt

![height:8cm](Bilder/030_aktiver-Betrieb.svg)

---

# Aktiver Betrieb — Stromverstärker

- Im aktiven Betrieb wirkt der Transistor wie ein **Strom-Verstärker**: mit dem kleinen Basisstrom steuert man die große Menge an Kollektorstrom

$$i_C(t) = B \cdot i_B(t)$$

- $B$ = **Stromverstärkung** (einheitenlos), im Datenblatt als $h_{FE}$
- Größenordnung: **Kleinsignal-Transistoren** $B \approx 100 \ldots 1000$ (BC547B / BC557B: oft $B = 200$), **Leistungstransistoren** $B \approx 40$ (BD139 / BD140)

---

# Stromverstärkung — Wasser-Vergleichsmodell

![height:9cm](Bilder/035_Transistor_animation.gif)

Quelle: Stefan Riepl, CC BY-SA 2.0 DE, via [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Transistor_animation.gif)

---

# Sättigungsbetrieb — Übergang

- Mit **"großem" Basisstrom** geht der Transistor vom aktiven Betrieb in die **Sättigung** über
- Der Basisstrom-Wert des **Übergangs** hängt **nicht vom Transistor, sondern vom Rest der Schaltung** ab
- Mit steigendem $I_B$ steigt $I_C = B \cdot I_B$ → der Spannungsabfall am **Kollektorwiderstand $R_C$** wächst → **$U_{CE}$ sinkt** (Maschenregel / Potenzialbetrachtung)
- $U_{CE}$ kann nicht ganz null werden — es bleibt eine kleine **Restspannung** übrig

---

# Sättigungsbetrieb — Ersatzschaltbild

- Niedrigster möglicher Wert: **Kollektor-Emitter-Sättigungsspannung**

$$U_{CE,sat} \approx 0{,}2\,V$$

![height:8cm](Bilder/040_Sättigungs-Betrieb.svg)

---

# Simulation — Betriebsarten durchlaufen

![width:15cm](Bilder/050_Betriebsarten-durchlaufen.svg)

- Eingangsspannung: $t = 0 \ldots 1\,ms$ konstant $0\,V$, dann von $0\,V$ auf $5\,V$ ansteigend bis $t = 10\,ms$ ($R_B = 150\,k\Omega$, $R_C = 1\,k\Omega$, $5\,V$ Versorgung)

---

# Simulation — die drei Bereiche

1. $t = 0 \ldots 2\,ms$: **Sperrbetrieb** — $I_C = 0$, $U_{CE} = 5\,V$
1. $t = 2 \ldots 7\,ms$: **aktiver Betrieb** — $I_C = B \cdot I_B$, mit steigendem $I_B$ **sinkt $U_{CE}$** (Grund: der **Rest der Schaltung**, nicht der Transistor)
1. $t \approx 7 \ldots 10\,ms$: **Sättigungsbetrieb** — $I_C$ steigt nicht mehr weiter, $U_{CE}$ bleibt auf kleinst-möglichem Wert ($U_{CE,sat} \approx 0{,}2\,V$)

---

# Invers-Betrieb

- Vierte Betriebsart, in der Praxis **nicht wichtig**
- Tritt meist auf, wenn man **versehentlich Kollektor und Emitter vertauscht**
- Der Transistor "funktioniert" dann zwar, aber **so schlecht, dass die gesamte Schaltung meist nicht funktioniert**

---

# Rechenmodell — npn-Transistor

- Oft kann man die Betriebsart **nicht vorhersehen** → Betriebsart **annehmen**, rechnen, danach **Voraussetzungen überprüfen**

---

| Betriebsart | Rechenansatz | Voraussetzungen (nachher überprüfen!) |
| --- | --- | --- |
| **Sperrbetrieb** | $I_B = 0$ | $U_{BE} < 0{,}7\,V$ |
| **aktiver Betrieb** | $U_{BE} = 0{,}7\,V$ und $I_C = B \cdot I_B$ | $I_B > 0$, $I_C > 0$ und $U_{CE} > U_{CE,sat}$ |
| **Sättigungsbetrieb** | $U_{BE} = 0{,}7\,V$ und $U_{CE} = U_{CE,sat} = 0{,}2\,V$ | $I_B > 0$ und $0 < I_C < B \cdot I_B$ |

---

# Rechenmodell — pnp-Transistor

- Gleiche Verhältnisse wie beim npn, nur alle **Ströme und Spannungen in die andere Richtung**

![width:16cm](Bilder/070_Ströme-und-Spannungen-bei-npn-vs-pnp.svg)

---

# Rechenmodell — pnp-Transistor

- Spannungen: $U_{EB}$ (Emitter–Basis, Diode, ca. $0{,}7\,V$) und $U_{EC}$ (Emitter–Kollektor)
- Ströme: $I_B$ **aus der Basis** heraus, $I_C$ **aus dem Kollektor** heraus, $I_E$ **in den Emitter** hinein

---

| Betriebsart | Rechenansatz | Voraussetzungen |
| --- | --- | --- |
| **Sperrbetrieb** | $I_B = 0$ | $U_{EB} < 0{,}7\,V$ |
| **aktiver Betrieb** | $U_{EB} = 0{,}7\,V$ und $I_C = B \cdot I_B$ | $I_B > 0$, $I_C > 0$ und $U_{EC} > U_{EC,sat}$ |
| **Sättigungsbetrieb** | $U_{EB} = 0{,}7\,V$ und $U_{EC} = U_{EC,sat} = 0{,}2\,V$ | $I_B > 0$ und $0 < I_C < B \cdot I_B$ |

---

# Ersatzmodelle — pnp-Transistor

![width:30cm](Bilder/080_Ersatzmodelle-pnp-Transistor.svg)

---

# Spannungen und Ströme — Konventionen

- **Eingangsseite:** $U_{BE}$ (npn) bzw. $U_{EB}$ (pnp); Basisstrom $I_B$
- **Ausgangsseite:** $U_{CE}$ (npn) bzw. $U_{EC}$ (pnp); Kollektorstrom $I_C$
- **Emitterstrom $I_E$** nur wenn nötig: fließt er durch ein Bauteil (z. B. $R_E$), wird er für die Berechnung benötigt
- Die **Spannung zwischen Kollektor und Basis** verwenden wir **nie**: Maschen legen wir als "Umweg" über den Emitter — von der Basis zum Emitter (über $U_{BE}$) und weiter zum Kollektor (über $-U_{CE}$)

---

# Transistor als Schalter — Zweck

- Lasten schalten, die **größere Ströme** benötigen, als eine Signalquelle liefern kann
- Auch **größere Versorgungsspannungen** (im Vergleich zur kleineren Steuerspannung) sind möglich

---

- Wie beim Relais: mit Hilfskontakten lassen sich ganze **Steuerungen** aufbauen — in digitalen **ICs** sind zum größten Teil Schalt-Transistoren verbaut

![width:26cm](Bilder/100_Relais-Pendant.svg)

---

# High-Side- und Low-Side-Schalter

**Zwei Varianten** der Anordnung von Schaltkontakt und Last:

- **Low-Side-Switch** (npn): Schaltelement **zwischen Last und GND** — entspricht dem Bild oben (bzw. SPS-**Sink**-Ausgang)

---
    
- **High-Side-Switch** (pnp): Schaltelement **zwischen Versorgungsspannung und Last** — in unseren Breiten eher üblich (im SPS-Bereich: **Source**-Ausgänge)

![width:26cm](Bilder/110_Relais-Pendant-pnp.svg)

---

# Betriebsarten im Schaltbetrieb

Die Kollektor-Emitter-Strecke ersetzt einen **Relais-Schaltkontakt**:

- **Sperrbetrieb** = **offener Schalter**: $I_C = 0$, die gesamte Versorgungsspannung fällt an der Kollektor-Emitter-Strecke ab (bei ohmscher Last)
- **Sättigungsbetrieb** = **geschlossener Schalter**: kein perfekter Kurzschluss, es bleibt $U_{CE,sat} \approx 0{,}2\,V$

---

# Aktiver Betrieb beim Umschalten

- Der **aktive Betrieb wird nur ganz kurz durchlaufen** — beim Ein- und beim Ausschalten
- Das Umschalten soll **möglichst schnell** erfolgen: während des Umschaltens treten **hohe Verlustleistungen** im Transistor auf

---

# Übersteuerungsfaktor $ü$

- Der eingeschaltete Transistor muss **sicher im Sättigungsbetrieb** sein — bleibt er im aktiven Betrieb, droht **Überlastung und Zerstörung**

$$I_B > \frac{I_C}{B}$$

- Problem: Die **Stromverstärkung $B$ streut stark** (BC547B: zwischen 200 und 450)

---

- Lösung: **Übersteuerungsfaktor** $ü$ (meist **3 bis 10**, sehr oft $ü = 5$)

- mindest-notwendiger Basisstrom $I_{B0}$
$$I_{B0} = \frac{I_C}{B} \qquad I_B = ü \cdot I_{B0}$$

- Der tatsächliche Basisstrom ist **um Faktor $ü$ größer** als der mindestens notwendige — eingestellt über den **Basis-Vorwiderstand**

---

# Verlustleistung

- Die Verlustleistung ist die Summe der Leistungen auf **Eingangs- und Ausgangsseite**:

$$P_V = U_{BE} \cdot I_B + U_{CE} \cdot I_C$$

- Beim **pnp-Transistor**: $U_{EB}$ und $U_{EC}$ verwenden
- Die **Eingangsleistung** ist meist viel kleiner als die Ausgangs-Verlustleistung → für Überschlagsrechnungen:

$$P_V \approx U_{CE} \cdot I_C$$

---

# Zusammenfassung

| Betriebsart | Bedeutung (Schalterblick) | $U_{BE}$ | $U_{CE}$ |
| --- | --- | --- | --- |
| **Sperrbetrieb** | offener Schalter | $< 0{,}7\,V$ | groß (gesamte Versorgungsspannung) |
| **aktiver Betrieb** | Übergang, schnell durchlaufen | $\approx 0{,}7\,V$ | $> U_{CE,sat}$, $I_C = B \cdot I_B$ |
| **Sättigungsbetrieb** | geschlossener Schalter | $\approx 0{,}7\,V$ | $U_{CE,sat} \approx 0{,}2\,V$ |

- Immer: **Betriebsart annehmen → rechnen → Voraussetzungen überprüfen**
- Sichere Sättigung über **Übersteuerungsfaktor** $ü \approx 5$
- Verlustleistung: $P_V \approx U_{CE} \cdot I_C$
