# Bericht: KartG Paket 1, Verbote, Zusammenschlüsse, Geldbußen und Verfahren, 25. 12. 2026

Branch `kartg-paket-1`. Kein Mensch hat die rechtliche Richtigkeit geprüft. Es ist das erste von drei Paketen zum Kartellgesetz 2005 (`reviews/kartg-pakete.json`): § 0 bis § 37.

## Was dazukommt

* `KartG/Geltung.lean` (§§ 3, 18, 20, 21, 23 bis 25): Wirkung im Inland, Ausnahmen, Marktanteile, Verordnungen.
* `KartG/NachDemZusammenschluss.lean` (§§ 15, 16, 19): Bekanntmachung, nachträgliche Maßnahmen, Anteile bei Banken.
* `KartG/Abstellung.lean` (§§ 6, 26 bis 28a): Vergeltung, Abstellung, Zusagen, Feststellungen.
* `KartG/GeldbusseSchuldner.lean` (§ 29 Abs 3, §§ 31, 32): Nachfolger, Mutter, Verbände.
* `KartG/Vollstreckung.lean` (§§ 34, 35): Exekution und Zwangsgeld.
* `KartG/Amtshilfe.lean` (§§ 35a bis 35e): Eintreibung über die Grenze.
* `KartG/AntragUndVeroeffentlichung.lean` (§§ 36, 37).
* `Fragen/Kartellrecht.lean`: 8 neue Fragen.

Die sieben vorhandenen Module haben jetzt die Schlüssel ihrer Stellen. `KartG.Pruefverfahren` rechnet neu § 17 Abs 3 (`vertragUnwirksam`). Verweise wie ‚nicht modelliert‘ sind berichtigt, wo ein neues Modul die Stelle rechnet. Veröffentlichte Ergebnisse ändern sich nicht. § 0 (Titel und Inhaltsverzeichnis) hat keinen Normtext, den `stand/` vergleichen könnte, und ist nicht eingetragen.

## Wort für Wort mit dem Text verglichen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `anwendbar` | § 24 Abs 2 und 3 | Auswirkung auf den inländischen Markt; Ausnahmen, bei der Kfz-Haftpflicht nicht für die Prämien |
| `Anlass.massnahme` | § 16 | „beruht“; „zu vertreten sind“; Z 2 nennt nur die Auflage |
| `Zweck.haltenErlaubt`, `Zweck.auftraege` | § 19 Abs 2 und 3 | „binnen einem Jahr“; „zu verlängern, wenn die Veräußerung innerhalb der Frist unzumutbar ist“ |
| `Auftrag.erlaubt` | § 26 Satz 2 | „nur dann“; „keine anderen gleich wirksamen Maßnahmen“ |
| `Interesse.berechtigt` | § 28 Abs 1a | „auch“; „es sei denn“ |
| `Beziehung.haftet` | § 29 Abs 3 | „ist … zu verhängen“; „kann auch“ |
| `Stufe.folge`, `ausgenommen` | § 31 Abs 2 bis 5 | Reihenfolge; nicht umgesetzt UND (unbekannt ODER distanziert) |
| `Pflicht.zwangsgeld` | § 35 Abs 1 lit a bis d | § 19 Abs 3 fehlt in der Liste |
| `Ersuchen.schritt` | § 35d Abs 4 | zuerst ergänzen lassen, zuerst Stellungnahme einholen |
| `Antragsteller.antragsrecht` | § 36 Abs 2 bis 4 | „nur“; Abs 3 |
| `durchRuecknahmeBeendet` | § 36 Abs 5 | „keine der Amtsparteien“; „binnen 14 Tagen nach Zustellung“ |
| `Entscheidung.veroeffentlichung` | § 37 Abs 1 | vier Fassungen |

## Befunde

* **Kein Zwangsgeld gegen die Bank, die ihre Anteile nicht verkauft** (`kartg_auftrag_an_bank`): § 35 nennt den Auftrag nach § 19 Abs 3 nicht. Es bleibt die Geldbuße bis 1 %.
* **§ 16 nennt nur Auflagen, nicht Beschränkungen** (`kartg_nachtraeglich`). Dafür gelten §§ 17 und 26.
* **Mitglieder eines Verbands haften nur bei EU-Kartellrecht** (`kartg_verband_mitglieder`).
* **§ 36 Abs 2a passt wörtlich nicht zu § 28a Satz 2** (`kartg_antrag_digital`): Danach könnte die Plattform nie beantragen, was § 28a ihr erlaubt. Steht als Spannung im Kopf.

## Auslegungen, bitte prüfen

* **§ 26, beendeter Verstoß mit fortdauernder Wirkung:** nur beim Missbrauch belegt (RS0124464), sonst `offen`.
* **§ 28 Abs 1a vor dem 1. März 2013:** Schadenersatz nein (RS0124142), Kronzeuge `offen`.
* **§ 29 Abs 3 vor dem 10. September 2021:** Mutter nur bei konkreter Mitwirkung (RS0134667), sonst `offen`; Nachfolger `offen`. Ein Verstoß über den Stichtag hinweg ist nicht gerechnet.
* **§ 19 Abs 2 Z 2:** Endet das Jahr an einem freien Tag, ist `offen`, ob der Verkauf am nächsten Werktag genügt.
* **§ 35 Abs 1:** Ohne Übergangsregel zählt der Tag der Entscheidung.
* **§ 36 Abs 5:** 14 Tage je Amtspartei, als Frist im Verfahren gerechnet.
* **§ 37 bis 30. April 2017:** ab- und zurückweisende Entscheidungen über Verstöße und Geldbußen `offen`. Anträge vor dem 1. März 2013 mit Entscheidung ab 10. September 2021 `offen`.
* **§ 35d Abs 5:** Umrechnung am Tag der Entscheidung, nicht des Exekutionstitels (so die Erläuterungen).

## Offene Issues

* **#145 und #149** bleiben offen. In den gelesenen Rechtssätzen steht dazu nichts Neues.

## Nicht gerechnet

* **§ 20** (wirtschaftliche Betrachtungsweise), **§ 25**, **§ 32 Abs 2** (Budget der Behörde), Form und Inhalt der Anmeldung (§ 10 Abs 1 bis 3), das zuständige Exekutionsgericht (§ 34 Abs 3), Kosten und Sprache ausgehender Ersuchen (§ 35b Abs 4 und 5).
* **§ 2 Abs 2 Z 2, 3 und 5** bleiben eine Eingabe, wie bisher.
* **Sachverhalte vor 2006** (KartG 1988).
* Jede dieser Stellen steht im Modulkopf mit Grund.

## Gesucht

Rechtssätze nach Norm zu allen Paragraphen der neuen Module (Justiz, VwGH, VfGH), abgefragt am 25. Dezember 2026. Ganz gelesen ist die rechtliche Beurteilung von 16 Ok 3/12, 16 Ok 3/07, 16 Ok 2/16 und 16 Ok 1/06, in Teilen 16 Ok 13/08, 16 Ok 8/08, 16 Ok 4/20 und 16 Ok 1/25w. Die übrigen Entscheidungen sind nur als Rechtssatz gelesen, auch 16 Ok 4/07 und 16 Ok 1/15. Das Erkenntnis des VfGH G 70/2025 ist nicht gelesen; sein Ergebnis steht im Beisatz zu RS0135380. Materialien: ErläutRV 926 BlgNR XXII. GP, 1804 BlgNR XXIV. GP, 1522 BlgNR XXV. GP, 951 BlgNR XXVII. GP.

Neu aus dem RIS geholt: die geltenden §§ 3, 6, 15, 16, 18 bis 21, 23 bis 28a, 31, 32, 34 bis 37 und § 86 KartG (Übergangsrecht), dazu alte Fassungen der §§ 24, 26, 28, 31, 32 und 34 bis 37. Der `.ris-cache` muss vor dem Gate kopiert werden. § 86 kommt erst mit Paket 3 in `stand/`.

## Prüfungen

* **Build:** alle 14 Module und das Fragenmodul ohne Fehler (300 Jobs). Kein Gate, kein Vollbau, kein Linkcheck.
* **Mutation:** Im ersten Lauf 391 von 409 gültigen Mutanten der sieben neuen Module getötet. Danach kamen Sätze dazu; `umsatzMitFaktor`, `Beziehung.haftet`, `Entscheidung.veroeffentlichung` und das neue `vertragUnwirksam` überlebt kein Mutant mehr. Es bleiben 10: Acht ändern nur Zahlen oder Angaben in zwei Beispiellisten, einer vertauscht zwei Summanden, einer ändert die Karfreitag-Wertung an einer Stelle, an der das Ergebnis gleich bleibt. Die Schlüssel in den sieben alten Modulen ändern keine Funktion, deshalb kein neuer Lauf dort.
* **Skripte und Zitate:** `check_sources.sh --ohne-tests`, 34 Python-Selbsttests und `stellen --streng` (126 Absätze, 332 Sätze) ohne Fehler. Gesetzeszitate der neuen Module online gegen das RIS: kein Fehler. `zitate_gate.py` meldet nichts zum KartG, endet hier aber mit Fehler wegen `BVG/Gleichheit.lean` (3 statt 2 Fehlzitate, Datei wie auf main). `hinweise --nur-fehler` meldet nichts zum KartG.
