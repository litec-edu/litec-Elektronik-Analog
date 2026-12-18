---
title: "Dioden"
author: Wolfgang Zukrigl
date: 02.09.2026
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

# Grundlegendes zu Dioden

## Schaltzeichen, Anschlussbezeichnungen und Gehäuseformen

Dioden sind Halbleiterbauelemente, bei denen ein so genannter p-dotierter und ein n-dotierter Halbleiter-Bereich aneinander grenzen. Dieser so genannte **pn-Übergang** funktioniert wie ein Strom-Ventil: **Strom kann nur in eine Richtung** durch die Diode fließen. In der **anderen Richtung sperrt** die Diode den Stromfluss.

![](Bilder/010_Diode-Schaltsymbol-und-Ring.gif){width=30%}

Quelle: [Elektronik-Kompendium](https://www.elektronik-kompendium.de/sites/bau/0201113.htm), Zugriff am 02.09.2026

1. Die beiden Anschlüsse heißen Anode (A) und Kathode (K). 
1. Die Kathode ist bei den konkreten Bauteilen mit einem Ring gekennzeichnet. Dieser Ring entspricht dem Querbalken im Schaltsymbol. 
1. Die Anode ist der positive Anschluss, die Kathode der negative Anschluss.

Eselsbrücke zum Merken der Anschlussbezeichnungen:

![](Bilder/020_Diode-Anode-und-Kathode.svg){width=30%}

Packages (Gehäuseformen) von Dioden:

![](Bilder/030_Diode-Packages.jpg){width=100%}

Quelle: [Facebook-Seite von electronicsbyte](https://www.facebook.com/electronicsbyte/photos/diode-packages/319691157638249/), Zugriff am 02.09.2026

# Polung der Diode - Verhalten in Durchlassrichtung und in Sperrrichtung

## Verhalten in Sperrrichtung

Wenn die Kathode ein höheres Potenzial als die Anode hat, dann sperrt die Diode. Sie ist in Sperrrichtung gepolt. Es fließt kein Strom, bzw. nur ein fast immer zu vernachlässignender kleiner Sperrstrom bzw. Leckstrom.

![](Bilder/040_Diode-in-Sperrrichtung.gif){width=50%}

Quelle: [Elektronik-Kompendium](https://www.elektronik-kompendium.de/sites/slt/1402281.htm), Zugriff am 02.09.2026

Der **Index "R"** bei $U_R$ und $I_R$ steht für **"Reverse"** (engl. für "umgekehrt"), also für Sperrspannung und Sperrstrom.

Da $I_R$ praktisch null ist, ist auch die Spannung am Vorwiderstand $R_V$ praktisch null. Die Spannung an der Diode $U_R$ ist dann gleich der Versorgungsspannung $U_{ges}$. In dieser Schaltung könnte man den Vorwiderstand auch weglassen (durch einen Kurzschluss ersetzen).

**Zusammenfassung: Eine Diode in Sperrrichtung verhält sich wie ein offener Schalter (eine Unterbrechung, bzw. ein elektrischer Leerlauf).**

Wichtig dabei ist, dass die Sperrspannung $U_R$ nicht größer als die **maximal zulässige Sperrspannung** der Diode sein darf. Ansonsten kann die Diode leicht zerstört werden.

## Verhalten in Durchlassrichtung

Wenn die Anode ein höheres Potenzial als die Kathode hat, dann leitet die Diode. Sie ist in Durchlassrichtung gepolt. Es fließt Strom, der Vorwärtsstrom $I_F$.

![](Bilder/050_Diode-in-Durchlassrichtung.gif){width=50%}

Quelle: [Elektronik-Kompendium](https://www.elektronik-kompendium.de/sites/slt/1402281.htm), Zugriff am 02.09.2026

Der **Index "F"** bei $U_F$ und $I_F$ steht für **"Forward"** (engl. für "vorwärts"), also für Durchlassspannung und Durchlassstrom.

Obwohl bereits bei kleinen positiven Spannungen (z.B. $U_{ges} = 0,3 V$) schon Strom durch die Diode fließt, ist dieser noch sehr, sehr klein. Ab etwa 0,6V fließt nennenswerter Strom. Wird der Strom durch die Diode bis zum maximal zulässigen Durchlassstrom $I_{F,max}$ erhöht, dann steigt die Spannung an der Diode nur noch geringfügig an, z.B. auf 0,8V.

Das einfachste Rechenmodell für eine Diode ist folgendes: Sobald Strom in Vorwärtsrichtung durch die Diode fließt, so fällt eine konstante Spannung von $U_F \approx 0,7 V$ an der Diode ab. 

Diese Durchlass-Spannung von 0,7V ist für Silizium-Dioden typisch. Bei anderen Halbleitermaterialien gibt es andere Spannungen. LEDs (Leuchtdioden) haben z.B. eine Durchlassspannung von 1,8V bis 3,3V, je nach Farbe.

**Zusammenfassung: Eine Diode in Durchlassrichtung verhält sich wie eine (ideale) Spannungsquelle. Unabhängig vom Strom $I_F$ (solange dieser positiv ist) ist die Spannug zwischen den Anschlüssen konstant.** Allerdings ist diese Ersatz-Spannungsquelle ein Verbraucher, kein Erzeuger. Man verwendet das Verbraucherzählpfeil-System ($U_F$ und $I_F$ in die gleiche Richtung), und $P_{verbraucht} =U_F \cdot I_F$ ist positiv, die Diode verbraucht also Leistung. Die Höhe der Durchlassspannung hängt von der Art des Halbleitermaterials und der Leistungsfähigkeit der Diode ab. Bei Kleinsignal-Siliziumdioden verwendet man **meist 0,7V**.

Wichtig dabei ist, dass der zeitliche Mittelwert des Durchlassstroms $I_F$ nicht größer als der **maximal zulässige Durchlassstrom $I_{F,max}$** der Diode sein darf. Ansonsten überhitzt die Diode und kann leicht zerstört werden.

## Noch nicht voll leitende Diode

Verwendet man das oben beschriebene Rechenmodell, so ist die Diode auch "noch nicht leitend", also "sperrend", wenn die Spannung $U_F$ zwar postiv, aber kleiner als 0,7V ist: $0 V < U_F < 0,7 V$. Strenggenommen ist die Diode in diesem Spannungsbereich bereits leitend: In diesem Fall fließt bei der realen Diode zwar schon ein kleiner Strom. Dennoch wird dieser aber vernachlässigt und als null angenommen. Die Diode verhält sich in diesem Spannungsbereich immer noch wie ein offener Schalter.

Für das einfache Rechenmodell gilt: Der gesamte Sperrbereich ist also nicht mehr einfach bei positiven Reverse-Spannungen, was gleichbedeutend ist mit negativen Forward-Spannungen, also $U_F < 0V$. Sondern der Sperrbereich erstreckt sich für das Rechenmodell über den Bereich $- \infty < U_F < 0,7 V$ (bzw. der Durchlassspannung der jeweiligen Diode).

Hier folgt die **Übungsaufgabe** "020_Übungsaufgabe-Durchlass-und-Sperrrichtung".

# I-U-Kennlinie einer Diode

Misst man die I-U-Kennlinie einer Kleinsignal-Siliziumdiode vom Typ 1N4148, so erhält man folgendes Diagram:

![](Bilder/060_Kennlinie-1N4148-aus-Simulation.svg){width=70%}

**Kurze Übungsaufgabe**: Überlegen Sie, wie dieses Diagramm aussehen würde, wenn man nicht die I-U-Kennlinie einer Diode, sondern eines 100-Ohm-Widerstand messen würde. Die Spannungsachse soll den Bereich -4V bis +4V abdecken, für die Stromachse überlegen Sie sich selbst einen sinnvollen Bereich.

Verwendet man als Näherung das einfache Rechenmodell, so würde die I-U-Kennlinie der Diode folgendermaßen aussehen:

![](Bilder/070_Kennlinie-Näherung.svg){width=70%}

Natürlich begeht man durch diese Näherung einen Rechenfehler. Da es für konkrete Rechnungen aber oft egal ist, ob die Spannung an der Diode und damit die anderen Spannungen um etwa 0,1V von den realen Werten abweichen, so ist diese Näherung für viele Anwendungen ausreichend.

# Kenngrößen für die Dimensionierung einer Diode

Die wichtigsten maximal zulässigen Kenngrößen (**absolute maximum ratings**) einer Diode sind:

1. Die **maximale Sperrspannung** $U_{R,max}$, die die Diode in Sperrrichtung aushalten kann, ohne zerstört zu werden.

1. Der **maximale Durchlassstrom** $I_{F,max}$, der durch die Diode fließen darf, ohne dass sie überhitzt und zerstört wird. Dabei handelt es sich um den zeitlichen Mittelwert des Stroms, der durch die Diode fließt. Der Spitzenstrom darf kurzzeitig höher sein, solange der zeitliche Mittelwert nicht überschritten wird.

1. Bei allen **Leistungs-Halbleiter-Bauelementen**, also auch bei Dioden für hohe Ströme, ist die **maximal zulässige Junction-Temperatur $T_{j,max}$** eine weitere wichtige Kenngröße. Die Junction-Temperatur ist die Temperatur des pn-Übergangs im Inneren der Diode, also des Siliziums selbst. Sie ist meist deutlich höher als die Umgebungstemperatur. Typsiche Werte sind 125°C, 150°C oder 175°C. Spezielle Gehäuseformen für Leistungsdioden ermöglichen eine Kühlung der Diode, z.B. mittels Montagemöglichkeit auf einem Kühlkörper, um die Junction-Temperatur bei gegbenem Strom zu senken, bzw. um den maximal zulässigen Strom zu erhöhen.

Die witchigsten Eigenschaften (**electric characteristics**) einer Diode sind:

1. Die **Durchlassspannung** $U_F$, die an der Diode abfällt, wenn Strom in Durchlassrichtung fließt.

1. Die "Geschwindigkeit" der Diode, also die **Schaltzeiten**.

Zu den Schaltzeiten: Ändert sich die Spannung einer Diode mit der Zeit, und die Diode wechselt von Sperr- in Durchlassrichtung oder umgehekrt, so dauert es eine gewisse Zeit, bis die Diode den Stromfluss entsprechend der neuen Spannung angepasst hat. Diese Zeiten wird als **Schaltzeiten** bezeichnet. Je kleiner die Schaltzeit ist, desto schneller kann die Diode auf Spannungsänderungen reagieren.

Beim Wechsel von Sperr- in Durchlassrichtung spricht können kurzzeitig durchaus einige Volt an der Diode abfallen und noch wenig Strom durch die Diode fließen, bevor die Spannung auf 0,7V abfällt. Dieses Verhalten nennt man **"Forward Recovery"**.

Beim Wechsel von Durchlass- in Sperrrichtung kann es kurzzeitig zu einem Stromfluss in Sperrrichtung kommen, bevor die Diode den Stromfluss stoppt. Dieses Verhalten nennt man **"Reverse Recovery"** und dauert z.B. bei einer 1N4148-Diode etwa 4ns. Die Reverse-Recovery-Time ist größer als die Forward-Recovery-Time.

Typische Werte:

| Diode | Max. Sperrspannung $U_{R,max}$ | Max. Durchlassstrom $I_{F,max}$ | Durchlassspannung $U_F$ | Schaltzeit / Reverse Recovery |
| --- | --- | --- | --- | --- |
| 1N4148 | 75 V |  150 mA | ca. 0,7 V | ca. 4 ns |
| 1N4007 | 1000 V | 1 A | typ. 0,9 V | ca. 2 µs |

Die 1N4148 ist eine typische Kleinsignal-Silizium-Diode in einem Glas-Gehäuse. Die 1N4007 ist eine typische Gleichrichter-Diode.

# Datenblätter für elektronische Bauelemente

Datenblätter elektronischer Bauelemente haben folgende wichtige Abschnitte:

1. **Features**: Am Anfang des Datenblatts, manchmal auch "Quick Reference" oder ähnlich genannt. Hier werden die wichtigsten Eigenschaften des Bauteils in Stichworten zusammengefasst. Wird zur Grobauswahl eines Bauteils verwendet.

1. **Maximum Ratings**: Hier sind Werte, die nicht überschritten werden dürfen, da ansonsten das Bauteil zerstört werden könnte.

1. **Electrical Characteristics**: Hier werden die elektrischen Eigenschaften des Bauteils detailliert beschrieben.

**Vorzeichenkonvention für Ströme**: In Datenblättern ist der Bezugssinn für Ströme folgender: Der Strom wird als in den Pin hineinfließend gezählt. Fließt ein Strom aus einem Pin heraus, so wird dieser Strom negativ anggeben (Bei Dioden ist das nicht relavant, erst bei Bauteilen mit mehr als zwei Anschlüssen).

**Übungsaufgabe**: Suchen Sie im Internet das Datenblatt der Schottky-Diode 1N5817:

1. Suchen Sie die drei genannten Bereiche "Features", "Maximum Ratings" und "Electrical Characteristics" im Datenblatt. Heißen diese Bereiche im Datenblatt genau so, oder anders?
1. Suchen Sie den Wert für die maximale zulässige Sperrspannung. In welchem Bereich suchen Sie?
1. Suchen Sie den Wert für die in Vorwärtsrichtung abfallende Spannung. In welchem Bereich suchen Sie?

# Leuchtdiode (LED)

Didoen wandeln die elektrisch zugeführte Energie in Strahlung um. Bei Siliziumdioden ist diese Strahlung im Infrarotbereich, und diese wird wirderum in Wärme umgewandelt. Bei Leuchtdioden (LEDs) ist die Strahlung auf Grund der verwendeten Halbleiter-Materialien im sichtbaren Bereich. LEDs sind also Dioden, die Licht-Strahlung emittieren (aussenden). Daher die Bezeichnung **LED = Light Emitting Diode**.

Die Frequenz bzw. Wellenlänge der Strahlung, also die Farbe der Lichtstrahlung, kann durch das verwendete HJalbleitermaterial beeinflusst werden. Gleichzeitig **hängt die Frequenz bzw. Farbe auch direkt mit der Schwellenspannung der LEDs zusammen**:

| Farbe | $U_F$ (typisch) |
| --- | --- |
| Infrarot | 1,2 V |
| Rot | 1,8 V |
| Gelb | 2,0 V |
| Grün | 2,2 V |
| Blau | 2,8–3,3 V |
| Weiß | 2,8–3,3 V |

*Hinweis:* Weiß wird meist als Mischung der Spektral-Farben Rot, Grün und Blau erzeugt. Daher werden weiße LEDs oft durch eine Kombination aus roten, grünen und blauen LEDs erzeugt. Alternativ können sie auch durch ein blaues Halbleitermaterial mit einer gelben Leuchtstoffschicht oder durch ein UV-emittierendes Halbleitermaterial mit einer Leuchtstoffschicht realisiert werden.

Im folgenden Bild sind einige 5mm-LEDs in verschiedenen Farben zu sehen. Die Helligkeit (Licht-Intensität) einer LED ist direkt proportional zur Stromstärke des Forward-Stroms $I_F$. Für eine typsiche Helligkeit verwendet man für diese LEDs **zwischen 10 und 20 mA**.

Die **Abflachung des Kunstoffgehäuses** entspricht, so wie der Ring bei den "normalen" Dioden, wiederum dem Querbalken im Schaltsymbol, und kennzeichnet somit die Kathode.

![](Bilder/090_5mm-LEDs.jpg){width=40%}

Quelle: [Reichelt](https://www.reichelt.at/at/de/shop/produkt/led_5_mm_bedrahtet_gelb_110_mcd_22_-10231), Zugriff am 02.09.2026

Schaltsymbol einer LED:

![](Bilder/080_Symbol_LED.svg){width=20%}

Quelle: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Symbol_LED_%2B-.svg?uselang=de), Zugriff am 02.09.2026, public domain

Hier folgt die **Übungsaufgabe** "030_Vorwiderstand-für-LED-berechnen".

# Durchbruch und Zenerdioden

## Durchbruchbereich einer Diode

Bisher wurde gesagt, dass bei Polung in Sperrrichtung kein Strom fließt. 

Das ist aber nur der Fall, solange die Sperrspannung $U_R$ kleiner als die **maximal zulässige Sperrspannung** $U_{R,max}$ ist. Wird diese Spannung überschritten, so kommt es zum **Durchbruch** der Diode. Es gibt zwei Arten von Durchbrüchen:

- Zener-Durchbruch (Zener Breakdown). Dieser Effekt tritt bei Dioden mit einer Durchbruchspannung von weniger als 5V auf. Er ist auf den Zener-Effekt zurückzuführen, der sich nur mit Quantenphysik erklären lässt.
- Lawinen-Durchbruch (Avalanche Breakdown). Dieser Effekt tritt bei Dioden mit Durchbruchspannungen von mehr als 5V auf.

Erhöht man beim Durchbruch den Sperrstrom $I_R$ weiter, so steigt die Sperrspannung $U_R$ nur mehr unwesentlich an. Wird die maximal zulässige Verlustleistung der Diode dabei nicht überschritten, $P_{verlust} = U_R \cdot I_R < P_{max}$, so kann die Diode auch in Sperrrichtung betrieben werden, **ohne Schaden zu nehmen**.

Die drei Betriebsbereiche einer Diode sind also:

1. Durchbruchbereich: $U_R > U_{R,max}$ (bzw. der Durchbruchspannung der jeweiligen Diode) und $I_R > 0 A$.
1. Sperrbereich: $-U_{R,max} < U_F < 0,7 V$ (bzw. der Durchlassspannung der jeweiligen Diode) und $I_F \approx 0 A$
1. Durchlassbereich: $I_F > 0 A$ und $U_F \approx 0,7 V$

Im folgenden Bild ist die Kennlinine einer Diode un diese drei Betriebsarten dargestellt. Beachten Sie die stark unterschiedlichen Skalen der Strom- und Spannungsachse für den positiven Bereich (Vorwärtsrichtung) und den negativen Bereich (Sperrrichtung). **Tatsächlich gibt es keinen Knick** in der Kennlinie beim Ursprung des Diagramms.

![](Bilder/095_Kennlinie_Diode_1N914-mit-Durchbruch.svg){width=70%}

## Zenerdioden

Ausgenutzt wird der Durchbruch bei den **Zenerdioden**. Diese Dioden werden so konstruiert, dass sie eine definierte Durchbruchspannung haben, die meist deutlich kleiner als die für die 1N4148 zulässigen 75V. Wegen ihrer Temperaturstabilität besonders beliebt sind Zenerdioden mit Durchbruchspannungen im Bereich von 5V. 

Beim **Schaltsymbol** befindet sich ein kleiner "Haken" beim Querbalken (siehe folgendes Bild).

Kennlinie von Zenerdioden der gleichen Baureihe, aber mit unterschiedlichen Durchbruchspannungen:

![](Bilder/100_Kennlinine-und-Schaltsymbol_z_diode.png){width=70%}

*Hinweis:* In Vorwärtsrichtung verhält sich eine Zenerdiode wie eine normale Diode.

**Vereinfachtes Rechenmodell für Zenerdioden:**

1. Im Durchbruch betriebene Zenerdiode: $U_R \approx U_Z$ (Zener-Spannung) und $I_R > 0 A$.
1. Sperrende Zenerdiode: $-U_{R,max} < U_F < 0,7 V$ und $I_F \approx 0 A$
1. Im Durchlassbetrieb betriebene Zenerdiode: $I_F > 0 A$ und $U_F \approx 0,7 V$

Dabei gilt: $U_F$ ist die Spannung in Durchlassrichtung, $U_R$ die Spannung in Sperrrichtung und damit $U_F = - U_R$. Das gleiche gilt für die Ströme: $I_F = - I_R$.

An dieser Stelle folgt die **Übungsaufgabe** "040_ideale_Zenerdioden-Stabilisierung".

# Temperaturabhängigkeit der I-U-Kennlinie

Wenn bei einem Widerstand aus einem Metalldraht die Temperatur steigt, dann sinkt der Strom durch den Widerstand (da der Widerstand größer wird). Dadurch sinkt auch die verbrauchte Leistung, und der Widerstand erwärmt sich dadurch weniger stark.

Bei einer Diode ist es genau umgekehrt: Wenn die Temperatur steigt, dann sinkt die Durchlassspannung $U_F$: Die I-U-Kennlinie verschiebt sich nach links, und zwar mit einem Wert von etwa **-2 mV pro Kelvin**. Ohne strombegrenzende Maßnahmen steigt der Strom durch die Diode, die Verlustleistung steigt und die Diode erwärmt sich noch mehr.

Obwohl -2mV/K scheinbar nur sehr wenig ist, so ist dieser Wert gar nicht so klein. Die Halbleiter-Materialien im Inneren von Dioden und anderen Bauteilen haben oft eine Temperatur, die deutlich über der Umgebungstemperatur liegt. 50°C oder bei Leistungshalbleitern sogar 100°C über der Umgebungstemperatur sind keine Seltenheit. Bei 50°C wärmerem Halbleiter verschiebt sich die Kennlinie daher schon um $-2 mV/K * 50 K = -100 mV$ nach links. Die Durchlassspannung sinkt z.B. von 0,7V auf 0,6V.

Das folgende Bild zeigt die (simulierte)Kennlinie einer 1N4148 bei 25°C und bei 75°C:

![](Bilder/110_Temperaturabhängigkeit-LED-Kennlinie.png)

## Thermische Zerstörung auf Grund thermischer Instabilität

Stellen Sie sich vor, Sie betreiben eine Gleichrichterdiode mit einer Durchlassspannung von 0,7V über den *zu kleinen Vorwiderstand* von 1 Ohm an einer Spannungsquelle von 1V.

1. Es stellt sich ein Strom von 300mA ein: $1 V = 1 \Omega * 300mA + 0,7 V$. Die Verlustleistung von $0,7 V \cdot 300mA = 210 mW$ erwärmt die Diode.

1. Die Temperatur der Diode steigt z.B. um 25K, und die Kennlinie verschiebt sich um $-2 mV/K * 25 K = -50 mV$ nach links. Die Durchlassspannung sinkt dadurch auf 0,65V.

1. Durch die kleinere Spannung an der Diode fällt nun mehr Spannung am 1-Ohm-Widerstand ab. Der Strom durch Widerstand und Diode steigt auf 350mA: $1 V = 1 \Omega * 350mA + 0,65 V$. Die Verlustleistung der Diode steigt von $0,65 V \cdot 350mA = 227,5 mW$ und erwärmt die Diode noch mehr.

1. Dieser Vorgang wiederholt sich immer weiter, bis der maximal zulässige Vorwärtsstrom überschritten wird. Die Diode wird dann zu heiß und dadurch zerstört. Dieses Verhalten nennt man **thermische Instabilität**.

Verhindert werden kann das durch einen ausreichend großen Vorwiderstand als strombegrenzende Maßnahme:

1. Betreibt man eine Diode beispielsweise mit einem Vorwiderstand von 100 Ohm an einer Spannungsquelle von 30,7V, so ergibt sich ebenfalls ein Strom von 300mA ($30,7V - 0,7V) / 100\Omega = 300mA$) und eine Verlustleistung von $0,7 V \cdot 300mA = 210 mW$.

1. Angenommen die Temperatur der Diode würde wieder um 25K steigen: Die Kennlinie verschiebt sich wieder um $-2 mV/K * 25 K = -50 mV$ nach links, und die Durchlassspannung sinkt dadurch auf 0,65V. Der Dioden-Strom steigt unwesentlich auf $(30,7V - 0,65V) / 100\Omega = 300,5 mA$. Die Verlustleistung sinkt aber: $0,65 V \cdot 300,5mA = 195,3 mW$. Die Diode kühlt sich wieder ab, die Kennlinie verschiebt sich wieder nach rechts, und der Strom sinkt wieder richtung 300mA. Die Diode pendelt sich also irgenwo bei einem Strom zwischen 300mA und 300,5mA ein.

Ein solches Verhalten nennt man **thermische Stabilität**. Die Diode kann also ohne Schaden betrieben werden.

**Wichtigste Erkenntnis**: Eine Diode darf nie ohne strombegrenzende Maßnahmen, meist also einem ausreichend großen Vorwiderstand in Vorwärtsrichtung betrieben werden.

# Parallel- und Serienschaltung von Dioden

## Parallelschaltung von Dioden

Ein 0,25W-Widerstand mit 100 Ohm kann maximal einen Strom von 50mA betrieben werden ohne zu überhitzen. Benötigt man aber mehr Strom, z.B. 70mA durch einen 100 Ohm-Widerstand, so könnte man zwei 0,25W-Widerstände mit 200 Ohm parallel schalten. 

Auch bei Dioden könnte man auf die Idee kommen, zwei gleiche Dioden, die je 1A Vorwärtsstrom aushalten, parallel zu schalten, um damit 2A Vorwärtsstrom zu ermöglichen. 

Das ist wegen der thermischen Isntabilität jedoch nicht möglich: Eine der beiden Dioden wird immer etwas wärmer als die andere. Dadurch verschiebt sich ihre Kennlinie nach links. Sie übernimmt damit mehr Strom als die andere Diode, welche dann weniger Strom übernimmt. Die erste Diode wird noch wärmer, die zweite kühler. Die Kennlinine verschieben sich weiter (erste Diode nach links, zweite Diode nach rechts), und die erste Diode übernimmt immer mehr Strom, bis sie zerstört wird.

Eine Ausnahme bilden Doppeldioden. Das sind zwei Dioden auf dem gleichen Silizium-Chip. Diese Dioden haben ddaher ie gleiche Temperatur und können parallel geschaltet werden.

## Serienschaltung von Dioden

Man könnte auch die Idee haben, zwei gleiche Dioden in Serie zu schalten, um damit die maximal zulässige Sperrspannung zu verdoppeln. Auch das ist nicht einfach möglich, da sich die Spannung nicht an den beiden sperrenden Dioden gleichmäßig aufteilt: Würde man z.B. zwei 1N4148 mit einer zulässigen Sperrspannung von 75V in Serie schalten, und diese an 120V legen, so fallen nicht 60V und 60V an jeder Diode ab, sondern im schlimmsten Fall 75V und 45V, was wiederum zur Zerstörung führen würde.

Hier folgt die **Übungsaufgabe** "050_Kühlung von Bauteilen-ohne-Kühlkörper".

# Verpolschutz-Dioden

Eine einfache und sehr oft verwendete Schutzmaßnahme gegen das "Verkehrt-herum-Einlegen" von Batterien bzw. das "Verpolen" von Spannungsquellen ist die **Verpolschutz-Diode**.

## Verpolschutz-Diode in Serie

![](Bilder/120_Verpolungsschutz_Diode_Seriell.png){width=40%}

Quelle: [Wikipedia - Verpolschutz](https://de.wikipedia.org/wiki/Verpolungsschutz)

Links wird die Versorgungsspannung angeschlossen, rechts die Last. Die Spannung an der Last ist um etwa 0,7V kleiner als die Versorgungsspannung. Verwendet man Schottky-Dioden, so ist der Spannungsabfall nur etwa 0,4V.

Wird die Versorgungsspannung verpolt, so sperrt die Diode, und es fließt kein Strom. Die Last ist also geschützt.

Nachteile:

- Die Spannung an der Last ist um etwa 0,7V kleiner als die Versorgungsspannung.
- Es entstehen Verluste: $0,7V \cdot I_{Last}$.

## Verpolschutz-Diode parallel

![](Bilder/130_Verpolungsschutz_diode-parallel.png){width=40%}

Quelle: [Wikipedia - Verpolschutz](https://de.wikipedia.org/wiki/Verpolungsschutz)

Im Normalfall sperrt die Diode, da sie in Sperrrichtung gepolt ist. Wird die Versorgungsspannung verpolt, so leitet die Diode und es fließt ein sehr hoher Strom. Dieser hohe Strom zerstört die Sicherung, und die Last ist geschützt. Bis die Sicherung schmilzt ist an der Last eine leicht negative Spannung von -0,7V (theoretisch).

- Vorteil: keine Verluste im Normalbetrieb
- Nachteil: Bei Verpolen muss gegebenenfalls die Sicherung gewechselt werden.
