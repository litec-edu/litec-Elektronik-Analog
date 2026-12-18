---
title: "Gleichrichter"
author: Wolfgang Zukrigl
date: 24.11.2026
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

# Grundlegendes

Gleichrichter verwendet man hauptsächlich um eine Netzwechselspannung - 230V direkt, oder vorher über einen Netztransformator auf eine kleinere Spannung herunter-transformiert - in eine Gleichspannung umzuwandeln.

Die **Eingangsspannung eines Gleichrichters ist also eine sinusförmige Wechselspannung**, die **Ausgangsspannung eine mehr oder weniger stabile Gleichspannung**, die dann eine Last versorgt.

Wenn der Gleichrichter nur aus Dioden besteht, dann erhält man eine zwar immer positive, aber noch relativ stark schwankende Gleichspannung. Mit einem **Glättungskondensator** kann die Ausgangsspannung stabiler (weniger stark schwankend) gemacht werden.

Zur Versorgung von elektronischen Schaltungen ist auch die geglättete Spannung noch ungeeignet, da sie eine zu starke **Welligkeit** (bzw. **Ripple** oder auch **Brummspannung**) enthält. Hier folgt meist eine weitere Stabilisierung mit Hilfe eines Linearspannungsreglers.

*Hinweis:* Ein Linearspannungsregler funktioniert auf Basis einer Zenerdiodenstabilisierung, gleicht aber deren Nachteil, die nur geringe Belastbarkeit, aus.

Ein vollständiges Trafo-Netzteil zur Versorgung elektronischer Schaltungen besteht aus den im Schaltplan gekennzeichneten Stufen: **Netztrafo** – **Brückengleichrichter** – **Glättungskondensator** – **Linearspannungsregler (7805)** – **Last**:

![](Bilder/010_Netzteil-Gesamtschaltplan.svg)

# Gleichrichterschaltungen ohne Glättungskondensator, mit ohmscher Last

## Einweggleichrichter

Ein Einweggleichrichter besteht aus einer Diode, die den Wechselstrom nur in einer Richtung durchlässt. Zusammen mit der ohmschen Last entsteht eine pulsierende Gleichspannung, die **nur aus der positiven Halbwelle** der Wechselspannung besteht.

![](Bilder/020_qucs-Einweggleichrichter.svg)

Genau genommen erscheint nicht die ganze positive Halbwelle am Ausgang: Erst wenn die Eingangsspannung die Durchlassspannung der Diode (0,7V) überschreitet, beginnt die Diode zu leiten. Die Ausgangsspannung ist also um die Durchlassspannung der Diode kleiner als die Eingangsspannung. 

Es werden **zwei Fälle** unterschieden: $u_{ein}(t) < 0,7 V$ und $u_{ein}(t) > 0,7 V$:

1. Solange die Eingangsspannung $u_{ein}(t)$ kleiner ist als 0,7V, **sperrt die Diode**. Es fließt noch kein Strom und die Ausgangsspannung $u_{aus}(t) = 0 V$. Der Laststrom ist ebenfalls $i_L(t) = 0 A$.
2. Sobald die Eingangsspannung größer als 0,7V wird, beginnt die **Diode zu leiten** und die Ausgangsspannung steigt an. Die Ausgangsspannung folgt also der Eingangsspannung, aber um 0,7V reduziert: $u_{aus}(t) = u_{ein}(t) - 0,7 V$. Der Laststrom ist dann einfach $i_L(t) = \frac{u_{aus}(t)}{R_L} = \frac{u_{ein}(t) - 0,7 V}{R_L}$.

![](Bilder/030_Zeitverlauf-Einweggleichrichter.svg)

Die Leitdauer ist also etwas kleiner als die halbe Periodendauer (10ms), die Sperrdauer etwas größer als 10ms.

An dieser Stelle kommt die **Übungsaufgabe Einweggleichrichter ohne Glättung**

## Brückengleichrichter

Ein Brückengleichrichter besteht aus **vier Dioden**, die so geschaltet sind, dass nur ein positiver Strom durch die Last fließen kann. Die negative Halbwelle der Eingangsspannung wird durch die Dioden umgekehrt, sodass auch sie zu einer positiven Spannung wird.

*Hinweis:* Es gibt sehr viele Varianten, wie die Schaltung gezeichnet werden kann. Die folgende Variante ist leicht zu merken:

- Wenn man den Stromfluss durch die Last betrachtet, fließt immer Strom von einer der beiden oberen Dioden zum oberen Lastanschluss. Der Strom, der beim unteren Lastanschluss wieder heraus fließt, fließt in eine der beiden unteren Dioden.
- Die Sekundärwicklung des Transformators wird an den beiden mittleren Anschlüssen der Brücke angeschlossen (wobei es egal ist, welcher der beiden Anschlüsse wo angeschlossen wird).

![](Bilder/040_qucs-Brueckengleichrichter.svg)

Wir unterscheiden **drei Fälle**:

1. $-1,4V < u_{ein}(t) < 1,4 V$: Der Betrag der Eingangsspannung ist kleiner als die Summe der Durchlassspannungen zweier Dioden. Die Eingangsspannung reicht nicht aus, um die Dioden zum Leiten zu bringen. **Alle vier Dioden sperren**, und es fließt kein Strom. Wegen $i_L(t) = 0 A$ ist auch die Ausgangsspannung $u_{aus}(t) = R_L \cdot i_L(t) = 0 V$. Auch der Eingangsstrom ist wegen der sperrenden Dioden $i_{ein}(t) = 0 A$.

2. Positive Eingangspannung, die groß genug ist: $u_{ein}(t) > 1,4 V$: Die Eingangsspannung ist größer als die Summe der Durchlassspannungen zweier Dioden. Die Dioden **D1 und D4 leiten, D2 und D3 sperren**. Die Ausgangsspannung folgt der Eingangsspannung, aber um die beiden Durchlassspannungen von D1 und D4 reduziert. Wegen der Maschenregel $u_{ein}(t) = U_{F1} + u_{aus}(t) + U_{F4}$ gilt: $u_{aus}(t) = u_{ein}(t) - 1,4 V$. Der Laststrom ist dann einfach $i_L(t) = \frac{u_{aus}(t)}{R_L} = \frac{u_{ein}(t) - 1,4 V}{R_L}$.

![](Bilder/050_pos-Halbschwingung.svg)

3. Negative Eingangsspannung, die betragsmäßig groß genug ist: $u_{ein}(t) < -1,4 V$: Die Eingangsspannung reicht aus, um die beiden Dioden **D2 und D3 zum Leiten** zu bringen. **D1 und D4 sperren**. Die Ausgangsspannung folgt der invertierten Eingangsspannung, aber um die beiden Durchlassspannungen von D2 und D3 reduziert. Wegen der Maschenregel $-u_{ein}(t) = U_{F2} + u_{aus}(t) + U_{F3}$ gilt: $u_{aus}(t) = -u_{ein}(t) - 1,4 V$. Der Laststrom ist dann einfach $i_L(t) = \frac{u_{aus}(t)}{R_L} = \frac{-u_{ein}(t) - 1,4 V}{R_L}$. 

   **Achtung:** In der Rechnung oben und in der Schaltung unten ist $-u_{ein}(t)$ positiv, da $u_{ein}(t)$ negativ ist.

![](Bilder/060_neg-Halbschwingung.svg)

Im Bild oben sind die **tatsächlichen Richtungen** der Eingangsspannung und des Eingangsstroms eingezeichnet. Strom und Spannung in der eingezeichneten Richtung sind positiv. Aber: Beim Beschriften dieser Pfeile, müssen diese mit $-u_{ein}(t)$ und $-i_{ein}(t)$ beschriftet werden, da die tatsächlichen Richtungen der Eingangsspannung und des Eingangsstroms entgegengesetzt zu den **gewählten Bezugsrichtungen** sind.

Von der Last aus betrachtet lassen sich der zweite und der dritte Fall zusammenfassen. Damit gilt für den Brückengleichrichter:

- $u_{aus}(t) = 0 V$ für $\left|u_{ein}(t)\right| < 1,4 V$
- $u_{aus}(t) = \left|u_{ein}(t)\right| - 1,4 V$ für $\left|u_{ein}(t)\right| > 1,4 V$

![](Bilder/070_Zeitverlauf-Brueckengleichrichter.svg){width=70%}

*Hinweis:* Der Betrag der Eingangsspannung $\left|u_{ein}(t)\right|$ ist im Diagramm oben als dünne schwarze Linie eingezeichnet.

An dieser Stelle kommt die **Übungsaufgabe Brückengleichrichter ohne Glättung**.

# Glättungskondensator zum Stabilisieren der Ausgangsspannung

Ein Glättungskondensator hat **meist eine große Kapazität** und wird parallel zur Last geschaltet, um die Ausgangsspannung zu stabilisieren. Er sorgt also für einen "glatteren" Verlauf der Ausgangsspannung (weniger Welligkeit).

![](Bilder/075_Glättungskondensator.svg)

Für die folgenden Betrachtungen sind folgende Zusammenhänge wichtig:

Die **Knotenregel** besagt: $i_{C}(t) = i_{zu}(t) - i_{ab}(t)$. Dabei ist $i_{ab}$ der Laststrom, und $i_{zu}$ der Strom, der vom Gleichrichter der Parallelschaltung von Glättungskondensator und Last zugeführt wird. 

Allgemein verhält sich ein Kondensator (und somit auch der Glättungskondensator) wie eine Spannungsquelle, die ihre Spannung nur langsam ändern kann. Je größer die Kapazität des Kondensators, desto langsamer kann sich die Spannung ändern.

Der Zusammenhang zwischen Strom und Spannung beim Kondensator lautet unter Anwendung des **Verbraucherzählpfeilsystems**:

$$ i_C = C \cdot \frac{\Delta u_C}{\Delta t} \Longrightarrow \Delta u_C = \frac{1}{C} \cdot i_C \Delta t $$

Der Term $i_C \Delta t$ ist die **Ladung** $\Delta Q$ in $As$ bzw. $C$ (**Coulomb**), die in der Zeit $\Delta t$ dem Kondensator zugeführt wird, und seine Spannung $u_C$ um $\Delta u_C = \frac {1}{C} \cdot \Delta Q$ erhöht (positives $i_C$ --> **Laden**). Bei negativem $i_C$ wird der Kondensator **entladen**, $\Delta Q$ und $\Delta u_C$ sind negativ, und seine **Spannung verringert** sich ($\Delta u_C < 0$).

Die Gleichungen oben wurden bisher nur für kurze Zeitintervalle $\Delta t$ verwendet. Die Intervalle mussten bisher so kurz sein, dass sich der Strom $i_C$ nicht wesentlich ändern konnte, und somit während $\Delta t$ als annähernd konstant betrachtet werden konnte. Für **längere Zeitintervalle** kann man die Gleichung aber auch anwenden, wenn man die Ladung $\Delta Q = i_C(t) \Delta t$ als **Fläche unter der Strom-Zeit-Kurve** ermittelt (*Hinweis:* Das mathematische Verfahren dazu, das Integrieren, lernen Sie erst später im Mathematikunterricht).

*Anmerkung für die Lehrperson:* Eventuell an dieser Stelle die Zerlegung einer Fläche in "Rechteckstreifen" zeigen.

**Hinweis zu negativen Flächen:** Was ist, wenn ein Strom negativ ist? Beginnen wir wieder mit einem kurzen Zeitintervall $\Delta t = 1 \mu s$ und einem während dieser Zeit annähernd konstanten, aber negativen Strom $i_C = -100 mA$. Dann gilt $\Delta Q_C = i_C \cdot \Delta t = -100 mA \cdot 1 \mu s = -100 nC$. Die Strom-Zeitfläche ist bei konstantem Strom ein Rechteck, hier allerdings mit negativem Strom und damit negativ zu zählendem Flächeninhalt. Dieser Zusammenhang lässt sich verallgemeinern: **Flächen unterhalb der Zeitachse (negativer Strom) sind negativ, Flächen oberhalb der Zeitachse (positiver Strom) sind positiv.**

Die Knotenregel besagt $i_{C}(t) = i_{zu}(t) - i_{ab}(t)$. Das gleiche gilt aber auch für die von diesen Strömen während einer Zeitspanne $\Delta t$ transportierte Ladung (tatsächlich ist die Knotenregel eine Konsequenz der **Ladungserhaltung**):

$$\Delta Q_{C} = \Delta Q_{zu} - \Delta Q_{ab}$$

Die Ladungen sind wieder die Flächen unter den jeweiligen Strom-Zeit-Kurven während $\Delta t$.

An dieser Stelle folgt die **Übungsaufgabe Glättungskondensator**

# Einweg- und Brückengleichrichter mit Glättungskondensator

Es ergibt sich sowohl beim Einweggleichrichter als auch beim Brückengleichrichter der **bekannte Spannungsverlauf**: Eine Gleichspannung mit noch großer Welligkeit bzw. Brummspannung.

Für die folgenden Simulationen wurde **ein konstanter Laststrom** angesetzt. Ein solcher Laststrom würde sich z.B. mit einem Linearspannungsregler ergeben, der Strom an eine nicht veränderliche Last liefert. 

*Hinweis:* Für eine Simulation verwendet man anstelle eines Lastwiderstands eine Stromquelle, die "Strom zieht", also elektrische Leistung aufnimmt (Spannung und Strom sind tatsächlich in die gleiche Richtung).

## Einweggleichrichter mit Glättungskondensator

![](Bilder/080_qucs-Einweggleichrichter-mit-Glättung.svg)

Betrachten Sie vorerst nur die Spannungen. Eine Erklärung zu den Strömen kommt weiter unten.

![](Bilder/090_Zeitverläufe_Einweggleichrichter-mit-Glättung.svg)

Durch den Glättungskondensator ändern sich die Phasen, während derer die Diode leitet bzw. sperrt. Die beiden Fälle sind:

1. Die **Diode sperrt** (ziemlich genau) während jener Zeitpunkte, **während derer die Ausgangsspannung abnimmt**. Dabei ist die Diodenspannung entweder negativ oder positiv, aber kleiner als 0,7V. Also ist die Eingangsspannung $u_{ein}(t)$ entweder kleiner als die Ausgangsspannung $u_{aus}(t) = u_C(t)$ oder zumindest noch nicht um 0,7V größer als die Ausgangsspannung.

   Es fließt nur Strom im Kondensator und in der Last: $i_{zu}(t)=0$. Der Kondensator wirkt dabei als Quelle. Er gibt zuvor gespeicherte Energie ab, und $i_C(t)$ ist negativ, bzw. fließt tatsächlich Strom beim Plus-Anschluss des Elektrolyt-Kondensators heraus und beim Minus-Anschluss hinein. Dabei entlädt sich der Kondensator und die Ausgangsspannung nimmt ab. $i_C(t) = -i_{L}(t)$.

   ![](Bilder/093_Einweggleichrichter-Stromfluss-Diode-sperrt.svg)

2. Die **Diode leitet** während jener Zeitpunkte, **während derer die Ausgangsspannung steigt**. Die Ausgangsspannung folgt der Eingangsspannung, aber um 0,7V reduziert: $u_{aus}(t) = u_{ein}(t) - 0,7V$.

   Der von der Transformator-Sekundärwicklung gelieferte Strom $i_{zu}(t)$ fließt durch die Diode und teilt sich auf: Einerseits in den Kondensator-Strom und andererseits in den Laststrom:  $i_{zu}(t) = i_C(t) + i_L(t)$. Der Kondensator wird aufgeladen und die Ausgangsspannung steigt an. Dabei nimmt der Kondensator wieder Energie auf, die er dann in der nächsten Sperrphase wieder abgeben kann.

   ![](Bilder/095_Einweggleichrichter-Stromfluss-Diode-leitet.svg)

**Weiterführende Hinweise:**

- Zwischen den beiden beschriebenen Phasen gibt es eine kurze Übergangsphase, in der Diode schon leitet, aber $i_{zu}(t)$ noch kleiner ist als $i_L(t)$. In dieser Phase wird der Kondensator noch weiter entladen, $i_C(t)$ ist noch negativ und $i_{zu}(t)$ und $-i_C(t)$ zusammen liefern den Laststrom. Diese Übergangsphasen sind sehr kurz und werden daher nicht weiter betrachtet. Sie sind in den Simulationen sichtbar, gehen aber nicht in die Berechnungen ein.

- Eigentlich passt es nicht gut ins Bild: Sowohl die Transformator-Sekundärwicklung ($u_{ein}$), als auch die Diode ($U_F=0,7V$) und den Kondensator ($u_C(t)$) stellen wir uns als Spannungsquellen vor: Die Diode mit einem konstanten Spannungsabfall von 0,7V und den Kondensator als nur langsam veränderbare Spannungsquelle. Diese drei Quellen sind in einem Kreis (einer Masche) angeordnet, was nur dann gut geht, wenn die drei "Quellen" geeignete Spannungen haben: $u_{ein}(t) = 0,7V + u_C(t)$. Die Kondensator-Spannung folgt, um 0,7V vermindert, der Eingangsspannung. Das funktioniert nur, weil die Eingangsspannung sich kontinuierlich sinus-förmig, und daher so langsam ändert, dass die Kondensator-Spannung "folgen" kann. Eine sich sprungartig ändernde Eingangsspannung würde zu Kurzschluss-artigen Kondensator-Ladeströmen führen.

  Auch mit der sich relativ langsam ändernden, sinusförmigen Eingangsspannung ist der Ladestrom des Kondensators zwar nicht Kurzschluss-artig, aber immer noch beträchtlich groß, wie wir weiter unten noch sehen werden.

## Brückengleichrichter mit Glättungskondensator

![](Bilder/100_Brueckengleichrichter-mit-Glättung.svg)

Betrachten Sie wiederum vorerst nur die Spannungen. Eine Erklärung zu den Strömen kommt weiter unten.

![](Bilder/110_Zeitverläufe_Brückengleichrichter-mit-Glättung.svg)

Es ergeben sich wieder drei Fälle, aber die Zeitdauern der Sperr- und Leitphasen der Dioden ändern sich durch den Glättungskondensator. Die drei Fälle sind:

1. **Alle vier Dioden sperren**, wenn die Eingangsspannung nicht um 1,4V (zwei Diodenspannungsabfälle) größer ist als die Ausgangsspannung bzw. Kondensator-Spannung.
2. **Dioden D1 und D4 leiten, und D2 und D3 sperren**. Dieser Fall ergibt sich bei positiver Eingangsspannung, die groß genug ist, um D1 und D4 zum Leiten zu bringen.
3. **Dioden D2 und D3 leiten, D1 und D4 sperren**. Dieser Fall ergibt sich bei negativer Eingangsspannung, die betragsmäßig groß genug ist, um D2 und D3 zum Leiten zu bringen.

Vom Kondensator und der Last aus betrachtet, lassen sich die Fälle 2 und 3 zusammenfassen.

1. Die **Dioden sperren während jener Zeitpunkte, während derer die Ausgangsspannung abnimmt**. Dabei ist die Eingangsspannung $u_{ein}(t)$ entweder kleiner als die Ausgangsspannung $u_{aus}(t) = u_C(t)$ oder zumindest noch nicht um 1,4V (zwei Dioden-Durchlassspannungen) größer als die Ausgangsspannung.

2. Entweder D1 und D4 oder D2 und D3 leiten. Die **Dioden leiten während jener Zeitpunkte, während derer die Ausgangsspannung steigt**. Die **Ausgangsspannung folgt dem Betrag der Eingangsspannung, aber um 1,4V reduziert**: $u_{aus}(t) = \left| {u_{ein}(t)} \right| - 1,4V$.

Hier folgt die **Übungsaufgabe Spannungen Brückengleichrichter**

## Stromflüsse beim Brückengleichrichter mit Glättung

### Fall 1 - Alle 4 Dioden sperren

Für die Ströme gilt das gleiche wie beim Einweggleichrichter: $i_{zu}(t)=0$, $i_C(t) < 0$, $i_C(t) = -i_{L}(t)$. Der **Kondensator wirkt als Quelle**, und gibt zuvor gespeicherte Energie ab. Dabei entlädt sich der Kondensator und die Ausgangsspannung nimmt ab.

Es ergibt sich folgender Stromfluss (tatsächliche Richtung):

![](Bilder/103_Strom-Sperrphase.svg)

### Fall 2 - D1 und D4 leiten, D2 und D3 sperren

Es ergibt sich folgender Stromfluss (tatsächliche Richtung) mit $i_{zu}(t) = $i_{ein}(t):

![](Bilder/104_Strom-Leitphase-D1-D4.svg)

### Fall 3 - D2 und D3 leiten, D1 und D4 sperren

Es ergibt sich folgender Stromfluss (tatsächliche Richtung) mit $i_{zu}(t) = $i_{ein}(t) = \left| i_{ein}(t) \right|$:

![](Bilder/105_Strom-Leitphase-D2-D3.svg)

### Beide Leitphasen zusammengenommen

Für beide Leitphasen (entweder D1 und D4, oder D2 und D3 leiten) gilt: Der Transformator-Wicklungs-Strom wird vom Gleichrichter gleichgerichtet zum positiven Strom $i_{zu}(t)$. Dieser **Strom teilt sich auf**: Einerseits in den Kondensator-Strom und andererseits in den Laststrom:  $i_{zu}(t) = i_C(t) + i_L(t)$. Der Kondensator-Strom ist positiv, der Kondensator wird aufgeladen und die Ausgangsspannung steigt an. **Dabei nimmt der Kondensator wieder Energie auf**, die er dann in der nächsten Sperrphase wieder abgeben kann.

# Analyse der Stromverläufe und Ladung des Glättungskondensators

Nun werden die in den Bildern oben schon gezeigten Stromverläufe untersucht. Da die Verhältnisse für Einweg- und Brückengleichrichter sehr ähnlich sind, wird **hier nur der Brückengleichrichter** betrachtet, und die wesentlichen **Unterschiede zum Einweggleichrichter werden nur im Text** angeführt.

![](Bilder/120_Strom-Zeitverläufe.svg)

## Dauer der Leit- und Sperrphasen

**Brückengleichrichter:**

- Die **Periodendauer** der Signale beträgt **10ms** (Dauer einer Halbschwingung bei 50Hz).
- Von diesen 10ms entfallen etwa 25% also **etwa 2,5ms auf die Leitphase** der Dioden und
- der Rest, also etwa 7,5ms auf die Sperrphase. Das kann man in den Bildern oben ablesen.

**Einweggleichrichter:** Hier ist die **Periodendauer** der Signale **20ms**. Aus den Simulationen kann man abschätzen: Die **Leitphase** der Diode beträgt etwa **3ms**, die Sperrphase etwa 17ms.

Diese Dauern können in etwa auch für andere typische Gleichrichter-Schaltungen als Schätzwerte verwendet werden. Bei kleinerer Kapazität des Glättungskondensators und daraus resultierender größerer Welligkeit, werden die Leitphasen etwas länger und die Sperrphasen etwas kürzer.

## Stromverläufe

Als Laststrom wurde ein konstanter Strom angenommen (100mA für die gezeigten Simulationen). Das ist auch eine "good practice" für die Berechnung: Man verwendet den maximal möglichen Laststrom als "worst case" für die Berechnung der Welligkeit. Bei kleinerem Laststrom ist die Welligkeit auch kleiner. Für eine möglichst einfache Berechnung gilt also: Der **Laststrom** $i_L(t)$ ist **konstant**.

Der **zufließende Strom** $i_{zu}(t)$, der vom Gleichrichter geliefert wird, ist nicht konstant, sondern **pulsierend**. Er ist nur während der relativ kurzen Leitphasen der Dioden größer null und ziemlich groß. In den wesentlich längeren Sperrphasen ist er null. Wegen der Dioden kann er aber nie negativ sein.

Auffallend ist, dass der **Spitzenwert** von $i_{zu}(t)$ beim Brückengleichrichter etwa 650mA beträgt und beim Einweggleichrichter sogar etwa 1A. Das ist **um den Faktor 6,5 (bzw. 10) größer** als der Laststrom von 100mA.

Für den Kondensatorstrom gilt $i_C(t) = i_{zu}(t) - i_L(t)$. Da der Laststrom $i_L(t)$ konstant ist (hier 100mA) weist der Kondensatorstrom den gleichen Kurvenverlauf auf, wie der Gleichrichterstrom $i_{zu}(t)$, nur um 100mA **nach unten verschoben**. Während $i_{zu}(t)$ also null ist, ist der Kondensatorstrom negativ (-100mA).

## Ladung des Glättungskondensators

Wie oben erläutert, ist die von einem Strom während einer Zeitspanne $\Delta t$ transportierte Ladung $\Delta Q$ die Fläche unter der Strom-Zeit-Kurve während $\Delta t$.

**Zugeführte Ladung während der Leitphase** $\Delta Q_{C,zu}$: Die im Bild oben mit `1` beschriftete Fläche ist die während der Leitphase der Dioden in den Kondensator zugeführte Ladung. Sie ist positiv, da der Kondensatorstrom $i_C(t)$ während der Leitphase positiv ist. Die Kondensatorladung $Q_C(t)$ wird während der Leitphase um $\Delta Q_{C,zu}$ größer. Der Kondensator wird aufgeladen und seine Spannung steigt. Allerdings lässt sich diese Fläche schwer abschätzen.

**Abgegebene Ladung während der Sperrphase** $\Delta Q_{C,ab}$: Die im Bild oben mit `2` beschriftete Fläche ist die während der Sperrphase der Dioden vom Kondensator abgegebene Ladung. $\Delta Q_{C,ab}$ ist negativ, da der Kondensatorstrom $i_C(t)$ während der Sperrphase kleiner null ist (Die Fläche ist unterhalb der Zeitachse).

Wegen $\Delta Q_{C,ab} < 0$ wird der Kondensator entladen. Seine Ladung $Q_C(t)$ verringert sich während der Sperrphase und dadurch wird auch die Kondensatorspannung (bzw. Ausgangsspannung) $u_C(t) = u_{aus}(t)$ kleiner.

Die Strom-Zeit-Fläche $\Delta Q_{C,ab}$ **lässt sich leicht abschätzen**: Sie ist in etwa rechteckig. Ihre Höhe beträgt $-100mA$ (der Laststrom) und ihre Breite etwa $7,5ms$ (die Dauer der Sperrphase). Damit ergibt sich für die abgegebene Ladung während der Sperrphase mit den oben gezeigten Werten:

$$\Delta Q_{C,ab} = -100mA \cdot 7,5ms = -750 \mu C$$

**Rückschluss auf die zugeführte Ladung während der Leitphase:** Während einer gesamten Periodendauer muss die Ladung, die dem Kondensator zugeführt wird, gleich der Ladung sein, die er während der Sperrphase abgibt:

1. Während der Leitphase steigt die Kondensatorspannung $u_C(t)$ an, und zwar um $\Delta u_{C,leit} = \frac{1}{C} \cdot \Delta Q_{C,zu}$.

1. Während der Sperrphase nimmt die Kondensatorspannung  $u_C(t)$ ab, und zwar um $\Delta u_{C,sperr} = \frac{1}{C} \cdot \Delta Q_{C,ab}$. Dabei ist $\Delta u_{C,sperr}$ negativ (weil auch $\Delta Q_{C,ab}$ negativ ist). Das bedeutet, dass die Spannung am Ende der Sperrphase kleiner ist als am Anfang der Sperrphase. Der Kondensator entlädt sich also.

1. Die Kondensatorspannung steigt während der Leitphase betragsmäßig um den gleichen Wert an, um den sie während der Sperrphase abnimmt. Nach einer Periodendauer (10ms bzw. 20ms beim Einweggleichrichter) ist die Kondensatorspannung nämlich wieder gleich wie am Anfang der Periodendauer. Damit gilt: $\Delta u_{C,leit} = \left| \Delta u_{C,sperr} \right|$ bzw. $\Delta u_{C,leit} = - \Delta u_{C,sperr}$. Damit sind aber auch die während der Leitphase zugeführte Ladung und die während der Sperrphase abgeführte Ladung betragsmäßig gleich groß:

$\Delta u_{C,leit} = \frac {1}{C} \Delta Q_{zu}$ und  $\Delta u_{C,sperr} = \frac {1}{C} \Delta Q_{ab}$

mit $\Delta u_{C,leit} = \left| \Delta u_{C,sperr} \right|$ ergibt sich $\frac {1}{C} \Delta Q_{zu} = \frac {1}{C} \left| \Delta Q_{ab} \right|$ und somit:

$\rightarrow \Delta Q_{C,zu} = \left| \Delta Q_{C,ab} \right| = 750 \mu C$

Anders ausgedrückt: Der zeitliche Mittelwert  des Kondensatorstroms während einer Periodendauer muss null sein. (Der zeitliche Mittelwert wird übrigens ebenfalls mit Flächen unter der Kurve berechnet; Methode des flächengleichen Rechtecks). Wäre der Kondensator-Strom-Mittelwert größer null, so hätte der Kondensator am Ende der Periode eine größere Ladung und damit eine größere Spannung als am Anfang. Wäre er kleiner null, so hätte der Kondensator am Ende der Periode eine kleinere Spannung als am Anfang.

**Zusammenfassung: Die mit `1` und `2` beschrifteten Flächen sind betragsmäßig gleich groß. Ihre "Größe" (Ladung) lässt sich während der Sperrphase leicht abschätzen, da diese Fläche annähernd rechteckig ist: $\Delta Q_{C,ab} = I_L \cdot \Delta t_{sperr}$**

Sollte der Laststrom dabei nicht konstant sein, so können Sie den Mittelwert des Laststroms für die Gleichung oben verwenden.

### Exkurs - Einschwingvorgang und stationärer Zustand

Wenn der Netztransformator an das Stromnetz angeschlossen wird, so dauert es einige Zeit, bis sich die Spannungen und Ströme auf die in den Simulationen gezeigten Werte eingependelt haben. Ganz zu Beginn ist der Kondensator nämlich vollständig entladen ($u_C(t) = 0 V$). Diesen Wert sieht man in den gezeigten Kurvenverläufen überhaupt nicht.

Wenn sich dann, so wie in den Bildern oben gezeigt, "nichts mehr ändert", also die Perioden sich vollkommen gleich wiederholen, dann ist der so genannte **stationäre Zustand** erreicht.

Die Zeit ab dem Anschließen des Transformators bis zum Erreichen des stationären Zustands wird als **Einschwingvorgang** bezeichnet. Tatsächlich dauert dieser Vorgang beim Simulationsmodell nur eine Periode und in der Praxis auch nicht viel länger. Erst bei schwingfähigen Schaltungen dauert der Einschwingvorgang wesentlich länger (Daher der Name "Einschwingvorgang").

Während des Einschwingvorgangs hat die Kondensatorspannung nach 10ms (Brückengleichrichter) bzw. 20ms (Einweggleichrichter) nicht den gleichen Wert wie am Anfang der Periode. Daher ist auch die während der Leitphase zugeführte Ladung $\Delta Q_{C,zu}$ nicht gleich der während der Sperrphase abgeführten Ladung $\Delta Q_{C,ab}$. Erst im stationären Zustand gilt $\Delta Q_{C,zu} = \left| \Delta Q_{C,ab} \right|$.

An dieser Stelle folgt der erste Teil der **Übungsaufgabe Brückengleichrichter - Ströme, Ladungen, Spannungen**.

## Spannungsschwankung (Welligkeit) der Ausgangsspannung

Bei einem Kondensator gilt $Q_C(t) = C \cdot u_C(t)$. Die Spannung am Kondensator ist also proportional zu seiner Ladung. Wenn die Ladung um $\Delta Q$ zunimmt, dann nimmt auch die Spannung um $\Delta u_C = \frac{1}{C} \cdot \Delta Q$ zu.

An dieser Stelle folgt die **Übungsaufgabe Differenzrechnung**.

Mit der Ladung kann man bei bekannter Kapazität des Glättungskondensators nun sofort die **Spannungsschwankung der Ausgangsspannung** (Welligkeit). In der Simulation oben wurde ein 470µF-Kondensator verwendet:

$$\left| u_{C,sperr} \right| = \frac{1}{C} \cdot \left| \Delta Q_{C,ab} \right|= \frac{1}{470 \mu F} \cdot 750 \mu C =  1,60V$$

Das ist der Betrag, um den die Ausgangsspannung während der Sperrphase abnimmt, und um den sie während der Leitphase wieder ansteigt. Die Ausgangsspannung schwankt also um etwa 1,6V. Der tatsächliche mit der Simulation ermittelte Wert beträgt 1,56V. Die Abschätzung ist also sehr gut.

Die beiden zuletzt angegebenen Formeln zusammen ergeben:

$$\left| \Delta u_{C} \right| = \frac{1}{C} \cdot \left|\Delta Q_{C,ab}\right| = \frac{1}{C} \cdot I_L \cdot \Delta t_{sperr}$$

Diese Formel beschreibt den Zusammenhang zwischen der **Spannungsschwankung** der Ausgangsspannung, der **Glättungskondensator-Kapazität**, und dem **Laststrom**. Die **Dauer der Sperrphase** kann mit den oben gezeigten Werten ganz gut abgeschätzt werden (7,5ms beim Brückengleichrichter, 17ms beim Einweggleichrichter).

Man sieht jetzt auch, was eine größere Spannungsschwankung (Welligkeit) verursacht:

1. Ein größerer Laststrom $I_L$
1. Eine kleinere Kapazität des Glättungskondensators $C$
1. Verwenden eines Einweggleichrichters (längeres $\Delta t_{sperr}$)

## Zu- und abgeführte Ladung

Man kann die Ladungen auch während einer ganzen Periode betrachten, also der Zeitspanne einer Leit- und einer Sperrphase. Es gilt: Die dem Kondensator insgesamt zugeführte Ladung während einer Periodendauer (10ms beim Brückengleichrichter, 20ms beim Einweggleichrichter) muss null sein, da der Kondensator am Ende der Periode wieder die gleiche Spannung hat wie am Anfang.

![](Bilder/130_Ladungen.svg)

1. Während einer Periodendauer transportiert der Gleichrichter mit dem Strom $i_{zu}$ eine Ladung $\Delta Q_{zu}$ zum Kondensator und zur Last. Im Bild mit den Stromverläufen oben, ist $\Delta Q_{zu}$ die mit `3` beschriftete Strom-Zeit-Fläche.

1. Die während einer Periodendauer zur Last transportierte Ladung ist $\Delta Q_L = I_L \cdot T_P$. Sie ist im Bild mit den Stromverläufen oben, die mit `4` beschriftete Fläche. Für die betrachteten Werte ergibt sich: $\Delta Q_L = 100mA \cdot 10ms = 1000 \mu C$.

1. Die während einer Periodendauer dem Kondensator durch den Strom $i_C$ zugeführte Ladung ist null, da die Spannung am Ende gleich groß ist wie am Anfang. Im Bild mit den Stromverläufen ist das die Summe der mit `1` und `2` beschrifteten Flächen. Wie oben erklärt ist die Fläche `1` positiv, und die Fläche `2` negativ, aber betragsmäßig gleich groß. Die Summe ist also null.

Nun muss auch für die Ladungen die **Ladungserhaltung im Knoten** gelten: Die dem Knoten während einer Periodendauer zugeführte Ladung $\Delta Q_{zu}$ muss gleich der Summe der während einer Periodendauer abgeführten Ladungen sein: $\Delta Q_{zu} = \Delta Q_L + \Delta Q_{C}$

Dadurch **erklärt sich die große Stromspitze** des Gleichrichterstoms $i_{zu}$. Wegen der gleich-großen Flächen muss der Spitzenstrom so groß sein, damit sich gleiche Flächen ergeben können.

An dieser Stelle folgtder zweite Teil der **Übungsaufgabe Brückengleichrichter - Ströme, Ladungen, Spannungen**

# Transformator-Ströme und Oberschwingungen

Diese impulsförmigen Ströme treten auch in der Transformator-Sekundärwicklung auf: Beim Einweggleichrichter nur die positive Spitze, beim Brückengleichrichter eine positive Spitze während der positiven Halbwelle der Wicklungsspannung und eine negative Spitze während der negativen Halbwelle.

Auch auf die Netzseite des Transformators übertragen sich diese Stromspitzen (übersetzt mit dem Windungszahlenverhältnis). Sie sind die Ursache für die **Störungen im Stromnetz**, die von den Netzbetreibern als **Oberschwingungen** bezeichnet werden. Zu große Oberschwingungen können andere Verbraucher stören, und müssen daher mit Netz-Filtern unterdrückt werden.

![](Bilder/140_Trafostrom.svg)

An dieser Stelle folgt der die **Übungsaufgabe Dimensionierung eines Gleichrichters**.

# Zusammenfassung der Eigenschaften von Gleichrichtern und Ausblick

- Beim Einweggleichrichter gibt es nur 0,7V Spannungsabfall, beim Brückengleichrichter 1,4V (zwei Dioden).
- Die Periodendauer ist beim Einweggleichrichter 20ms, beim Brückengleichrichter 10ms.
- Die Sperrphase der Dioden ist beim Einweggleichrichter etwa 17ms, beim Brückengleichrichter etwa 7 bis 8 ms.
- Die Ausgangsspannung des Brückengleichrichters hat bei gleicher Kapazität des Glättungskondensators und gleichem Laststrom eine **geringere Welligkeit** als die Ausgangsspannung des Einweggleichrichters. Der Grund ist die **kürzere Sperrphase** der Dioden beim Brückengleichrichter.
- Die Stromspitzen des Gleichrichterstroms $i_{zu}$ sind beim Einweggleichrichter **größer** als beim Brückengleichrichter: Beim Einweggleichrichter muss während einer Periode von 20ms die einzelne vorhandene Stromspitze von $i_{ein} die Fläche $I_L \cdot 20ms$ haben. Beim Brückengleichrichter treten während 20ms zwei Stromspitzen auf, die beide zusammen diese Fläche haben müssen. Diese einzelne Stromspitze beim Einweggleichrichter muss daher **größer** sein als die zweiStromspitzen beim Brückengleichrichter.
- Beim Einweggleichrichter wird die Transformator-Wicklung mit Gleichstrom belastet (der nur positive Strom hat einen Gleichanteil). Daher werden Einweggleichrichter in der Praxis äußerst selten verwendet.
- Keinesfalls dürfen Einweggleichrichter verwendet werden, um die 230V Netzspannung direkt zu gleichrichten. Mit Gleichstrom darf das Stromnetz nicht belastet werden. Tatsächlich führen sogar bei Brückengleichrichtern Unsymmetrien der Dioden zu einem kleinen Gleichstromanteil in den Transformatoren in den Umspannwerken, was erhöhte Verluste und Geräuschentwicklung (Brummen) zur Folge hat.
- Die Ströme erzeugen Oberschwingungen. Zusammen mit dem Innenwiderstand des Stromnetzes führen die impulsförmigen Ströme der vielen im Stromnetz vorhandenen Gleichrichter zu Spannungsabfällen, die nur während der Maxima der Netzspannung (Leitphasen der Dioden) auftreten. Daher weist die Netzspannung bei den Verbrauchern keine "schöne" Sinusform mehr auf, sondern ist verzerrt: Die Spitzen der Netzspannung sind abgeflacht.

Brückengleichrichter sind nach wie vor stark verbreitet. Sie sind meist die erste Stufe in modernen Schaltnetzteilen und richten die 230V Netzspannung gleich. Allerdings wird hier eine sehr große Welligkeit toleriert, da die nachfolgenden Stufen (Schaltregler) die Spannung auf die gewünschte Gleichspannung stabilisieren. Dadurch sind die Stromspitzen auch nicht so stark ausgeprägt, und die Oberschwingungen im Stromnetz geringer.

Um die Netzstörungen noch weiter zu reduzieren, werden in modernen Schaltnetzteilen sogenannte **Power-Factor-Correction-Schaltungen** (PFC) eingesetzt. Sie sorgen dafür, dass der Strom aus dem Netz sinusförmig ist und keine Oberschwingungen erzeugt werden.