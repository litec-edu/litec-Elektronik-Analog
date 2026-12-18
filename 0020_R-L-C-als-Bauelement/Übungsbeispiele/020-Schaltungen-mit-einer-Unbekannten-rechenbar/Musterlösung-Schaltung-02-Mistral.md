# Musterlösung – Schaltung 2: Netzwerk mit Stromquelle im Zweig

**Gegeben:** Uq = 20 V, R1 = 100 Ω, R2 = 200 Ω, R3 = 100 Ω, Iq = 50 mA (Pfeil nach unten)

**Gesucht:** I2, U2, Ströme durch R1 und R3, U1, U3, Spannung über der Stromquelle, P(Iq)

## Ansatz

Zuerst den Stromfluss überlegen, dann als Unbekannte direkt den Strom ansetzen:

$$I_2 = \text{Strom durch R2, von oben nach unten}$$

In Worten ausgedrückt (keine weiteren Unbekannten):

- Spannung über R2: $U_2 = R_2 \cdot I_2 = 200\,\Omega \cdot I_2$
- Strom durch R1 (von links nach rechts) $= \dfrac{U_q - U_2}{R_1} = \dfrac{20\,\text{V} - 200\,\Omega \cdot I_2}{100\,\Omega}$
- Strom durch R3 (von oben nach unten) $= I_q = 50\,\text{mA}$

## Gleichung aufstellen und lösen

Knotenregel am oberen Knoten: Zuflüsse = Abflüsse

$$\frac{20\,\text{V} - 200\,\Omega \cdot I_2}{100\,\Omega} = I_2 + 50\,\text{mA}$$

Multiplikation mit 100 Ω:

$$20\,\text{V} - 200\,\Omega \cdot I_2 = 100\,\Omega \cdot I_2 + 5\,\text{V}$$
$$15\,\text{V} = 300\,\Omega \cdot I_2$$

$$\boxed{I_2 = 50\,\text{mA}}$$

## Weitere Werte

| Größe | Berechnung | Ergebnis |
|---|---|---|
| U2 | 200 Ω · 50 mA | **10 V** |
| Strom durch R1 | (20 V − 10 V) / 100 Ω | **100 mA** |
| U1 | 100 Ω · 100 mA | **10 V** |
| U3 | 100 Ω · 50 mA | **5 V** |
| Spannung über der Stromquelle | 10 V − 5 V | **5 V** (Pluspol oben) |
| P(Iq) | 5 V · 50 mA | **250 mW** (aufgenommen) |

## Probe

Knotenregel: 100 mA = 50 mA + 50 mA ✓
Masche: U1 + U2 = 10 V + 10 V = 20 V = Uq ✓
