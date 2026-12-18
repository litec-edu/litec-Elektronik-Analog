# Musterlösung – Schaltung 3: Stromquelle speist Netzwerk mit Spannungsquelle im Zweig

**Gegeben:** Iq = 200 mA (speist Knoten A), R1 = 100 Ω, R2 = 100 Ω, Uq = 4 V (Pluspol oben, zur R2-Seite)

**Gesucht:** I1, U1, I2, U2, P(R1), P(R2), P(Uq), P(Iq)

## Ansatz

Zuerst den Stromfluss überlegen: Die Stromquelle drückt 200 mA in den Knoten A, der Strom verteilt sich auf die beiden Parallelzweige. Direkt den Strom als Unbekannte ansetzen:

$$I_1 = \text{Strom durch R1, von oben nach unten}$$

Größen in Worten (keine weiteren Unbekannten):

- Spannung über R1: $U_1 = R_1 \cdot I_1 = 100\,\Omega \cdot I_1$ (liegt am Knoten A gegen die untere Leitung)
- Masche der beiden Parallelzweige: $U_1 = U_2 + U_q$, also Spannung über R2: $U_2 = 100\,\Omega \cdot I_1 - 4\,\text{V}$
- Strom durch R2 (von oben nach unten) $= \dfrac{100\,\Omega \cdot I_1 - 4\,\text{V}}{100\,\Omega}$

## Gleichung aufstellen und lösen

Knotenregel am Knoten A: Zuflüsse = Abflüsse

$$200\,\text{mA} = I_1 + \frac{100\,\Omega \cdot I_1 - 4\,\text{V}}{100\,\Omega}$$

Multiplikation mit 100 Ω:

$$20\,\text{V} = 100\,\Omega \cdot I_1 + 100\,\Omega \cdot I_1 - 4\,\text{V}$$
$$200\,\Omega \cdot I_1 = 24\,\text{V}$$

$$\boxed{I_1 = 120\,\text{mA}}$$

## Weitere Werte

| Größe | Berechnung | Ergebnis |
|---|---|---|
| U1 | 100 Ω · 120 mA | **12 V** |
| Strom durch R2 | 200 mA − 120 mA | **80 mA** |
| U2 | 100 Ω · 80 mA | **8 V** |
| P(R1) | 12 V · 120 mA | **1,44 W** |
| P(R2) | 8 V · 80 mA | **640 mW** |
| P(Uq) | 4 V · 80 mA | **320 mW** (aufgenommen, wird geladen) |
| P(Iq) | 12 V · 200 mA | **2,4 W** (abgegeben) |

## Probe

Knotenregel A: 120 mA + 80 mA = 200 mA ✓
Parallelzweige: U2 + Uq = 8 V + 4 V = 12 V = U1 ✓
Leistungsbilanz: 2,4 W = 1,44 W + 0,64 W + 0,32 W ✓
