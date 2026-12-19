---
author: Wolfgang Zukrigl
date: 18.12.2026
---

# Vergleich Qucs-S und LTspice

1. Qucs-S verwendet die gleichen Modelle wie LTspcice (z.B. für den BC457B), was vermutlich daran liegt, dass bei der Installation bzw. beim ersten Start von Qucs-S ein "Kompatibilitäts-Modus" angegeben werden muss, und ich hier "LTspice" gewählt habe.

1. Wenn man in Qucs-S das Standard-BJT-Modell verwendet und nur den Parameter `BF` verwändert ("ideale maximale Strom-Verstärkung in Vorwärtsrichtung), so verhält sich der Transistor anders:
   - Keine Early-Spannung, also flache Ausgangs-Kennlinien im aktiven Bereich.
   - Die Basis-Emitterdiode hat - glaube ich - einen größeren Spannungsabfall (das müsste man noch einmal überprüfen)
   - Die Sättigungsspannung ist größer und entspricht damit eher den 0,2V die wir immer ansetzen.