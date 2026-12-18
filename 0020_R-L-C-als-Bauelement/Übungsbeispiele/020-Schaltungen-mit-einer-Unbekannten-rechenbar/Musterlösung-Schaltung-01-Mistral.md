# Musterlösung – Schaltung 1: Netzwerk mit Stromquelle

**Gegeben:** Uq = 12 V, R1 = 100 Ω, R2 = 200 Ω, Iq = 30 mA (Pfeil nach unten)

**Gesucht:** I2, U1, U2, P(Iq)

## Ansatz

Eine Ersatzwiderstandsformel ist nicht möglich (Stromquelle hat keinen Widerstandswert). Deshalb direkt die gesuchte Größe als Unbekannte ansetzen:

$$I_2 = \text{Strom durch R2, von oben nach unten}$$

Knotenregel am oberen Knoten: Strom durch R1 (von links nach rechts) $= I_2 + 30\,\text{mA}$

## Gleichung aufstellen und lösen

Masche um den ganzen Kreis (Spannungen im Uhrzeigersinn, Strom durch R1 = I2 + 30 mA):

$$R_1 \cdot (I_2 + 30\,\text{mA}) + R_2 \cdot I_2 = U_q$$

$$100\,\Omega \cdot (I_2 + 30\,\text{mA}) + 200\,\Omega \cdot I_2 = 12\,\text{V}$$
$$100\,\Omega \cdot I_2 + 3\,\text{V} + 200\,\Omega \cdot I_2 = 12\,\text{V}$$
$$300\,\Omega \cdot I_2 = 9\,\text{V}$$

$$\boxed{I_2 = 30\,\text{mA}}$$

## Weitere Werte

| Größe | Berechnung | Ergebnis |
|---|---|---|
| Strom durch R1 | 30 mA + 30 mA | **60 mA** |
| U1 | 100 Ω · 60 mA | **6 V** |
| U2 | 200 Ω · 30 mA | **6 V** |
| P(Iq) | 6 V · 30 mA | **180 mW** (aufgenommen) |

## Probe

U1 + U2 = 6 V + 6 V = 12 V = Uq ✓
