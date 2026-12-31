# Fristen nach dem Grundkauf und beim Wildschaden auf der Fristenübersicht

Zusatz zu Thema S, folgt auf die Entscheidungsbäume „Grund und Jagd“ (PR #1601). Stand 31. Dezember 2026.

## Inhalt

* `GrundkaufLaender`: acht Zeilen (Burgenland, Kärnten, Niederösterreich, Oberösterreich, Salzburg, Steiermark, Tirol, Vorarlberg) unter
  „Kauf und Vertrag“. Sie ersetzen die Sammelzeile `grundverkehrAntrag` in `Alltagsfristen/Uebersicht` samt den Sätzen
  `wirkt_grundverkehr` und `frei_passt_grundverkehr`; deren Aussagen stehen jetzt im neuen Modul.
* `WildschadenLaender`: sieben Zeilen (ohne Tirol und Wien) unter „Schaden und Verjährung“, je Land die erste Meldung bei der Jagd.
* Je ein Hinweis mit Link auf die Bilder. Der alte Hinweis „Grundkauf“ ist in den neuen aufgegangen.
* `stand/`: neu eingetragen sind §§ 14 K-GVG, 51 und 63 S.GVG, 17, 27, 29 und 54 StGVG, 15, 27 und 32 Vbg. GVG.

## Quelle

Jede Frist und jede Folge am Wortlaut im RIS gelesen, Fassung vom 31. Dezember 2026 und zum 1. Jänner 2027; die genannten Paragraphen sind
gleich.

## Zweifel

* **Salzburg und Vorarlberg, Grundkauf:** Die Fachmodule rechnen die drei Monate nicht. `grundkauf_nur_hier` hält nur die abgelesene Zahl fest.
* **Oberösterreich:** Das Gesetz zählt ab „Entstehen des Rechtstitels“; die Zeile sagt „Vertragsabschluss“, weil sie vom Kauf handelt.
* **Wildschaden im Wald:** Die Spalte „Dauer“ nennt nur die Frist am Feld, die längere steht im Text der Zeile.
* **Vorarlberg, Wildschaden:** § 60 nennt keine Folge der versäumten drei Monate. Die Zeile sagt das.
* **Freie Tage:** Beim Wildschaden rechnen die Fachmodule mit Verschiebung (Lesart). Die Seite rät zum früheren Tag.

## Prüfungen

* Mutation von `dauer` (`-j 1`): `GrundkaufLaender` 16, `WildschadenLaender` 14 gültige Mutanten, alle getötet.
* `--wfail`: beide Module und alle, die sie oder `Alltagsfristen/Uebersicht` importieren.
* Tests der Fristenübersicht und ihrer Beiträge. Nicht gelaufen: Vollbau, npm-Bau, Gate.
* Fünf Sätze hängen nicht an `dauer`, sondern an den Fachmodulen und werden von diesen Mutanten nicht berührt: `grundkauf_frei_offen`,
  `wildschaden_wald`, `wildschaden_sorgfalt`, `wildschaden_vbg_schlichtung`, `wildschaden_hoechstfrist`.
