# litec_Elektronik-Analog

Git-Repo für den Unterricht in Elektronik (nur Analogtechnik, für Digitaltechnik sollen andere Repos verwendet werden).

## Lizenz

Alle Dokumente in diesem Repository sind unter der  [Creative-Commons CC0](https://creativecommons.org/publicdomain/zero/1.0/)-Linzenz als public-domain freigegeben.
.
Erstellt von Wolfgang Zukrigl 2026. Mitarbeitende sind willkommen!

Mitarbeitende:

- Wolfgang Zukrigl


## Mitmachen

Voraussetzung: markdown und git verwenden. Word und Powerpoint (bzw. die entsprechenden Libreoffice-Produkte) weitestgehend vermeiden!

Präsentationen sollten in marpit-markdown erstellt werden.

Andere schlecht versionierbare binäre Formate sollten ebenfalls vermieden werden, aber es gibt sinnvolle Ausnahmen (z.B: Mathcad-Berechnungen, LT-Spice-Simulationen)

Für Simulationen bietet sich QUCS-S an, da Schaltungen und Diagramme sehr einfach in svg-Dateien exportiert werden können und z.B. mit Inkscape weiterbearbeitet werden können.

## Rendern der markdown- und marpit-Dokumente

Aus den markdown-Dokumenten werden PDF-Dateien mit pandoc erstellt. 

Präsentationen sind marpit-markdown-Dokumente. Aus diesen werden mit [marpit](https://marpit.marp.app/) PDF-Folien erzeugt.

Das Skript `update_pdfs.sh` kann verwendet werden, um nach Änderungen an markdown bzw. marpit-Dokumenten die PDFs neu zu generieren.
