# -*- coding: utf-8 -*-
# Verlustleistung eines npn-Transistors im aktiven Betrieb (beim Umschalten)
# Herleitung siehe 040_npn-Transistor-als-Schalter.md, Teil 3

import numpy as np
import matplotlib.pyplot as plt

# Eingangsspannung im Bereich des aktiven Betriebs (in V)
Uein = np.linspace(1.4, 2.4, 200)

# Verlustleistung in mW:
# I_C = (7.4 - 3*Uein)/10k * 200  (in mA: (7.4 - 3*Uein)*200/10)
# U_CE = Uein - 1.4
Pv = (7.4 - 3 * Uein) * 200 / 10 * (Uein - 1.4)

print(f"Maximale Verlustleistung: {Pv.max():.1f} mW bei U_ein = {Uein[Pv.argmax()]:.2f} V")

plt.plot(Uein, Pv)
plt.title("Verlustleistung Transistor aktiv")
plt.xlabel("U_ein / V")
plt.ylabel("P_V / mW")
plt.grid(True)
plt.show()
