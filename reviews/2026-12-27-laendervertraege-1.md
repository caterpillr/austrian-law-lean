# Verträge mit anderen Ländern, Paket 1 (27. 12. 2026)

Neue Seiten `vertraege.html` (Dachseite) und `rechtshilfe.html` (erste Themenseite), Gruppe „Andere Länder“ im Menü „Alltag“.
Daten: `site/laendervertraege.json`; Erzeuger `tools/laendervertraege.py`; Test `verify/test_laendervertraege.py`.
Lean: `AustrianLawLean/Gruppen/Rechtshilfevertraege.lean` und die erzeugte `…Liste.lean`.

## Regeln der Zuordnung

* Zweiseitig ist, was in `site/umfang.json` (Bund, Stand 9. 12. 2026) den Typ „Vertrag – …“ ohne „Multilateral“ (auch
  „Mutlilateral“) trägt: 1 895 Verträge, dazu 1 270 mehrseitige (nur als Hinweis; der Auftrag nennt 1 269).
* Land: Verzeichnis RIS-Bezeichnung → Name (`laender`); unbekannte Bezeichnung bricht die Prüfung ab. Eine Ausnahme je
  Gesetzesnummer: 10002535 steht im RIS unter „Vereinigtes Königreich“, betrifft nach dem Titel die Bahamas.
* Früher: UdSSR, Jugoslawien, Bundesrepublik Jugoslawien, Serbien und Montenegro, DDR. „Zaire“ steht bei den heutigen Staaten.
* Mehrere Partner (13 Verträge) stehen einmal in einem eigenen Abschnitt; in den Themenzahlen zählen ihre Länder mit.
* Thema: Korrektur je Nummer, sonst Eintrag der Themenseite, sonst das erste passende Titelmuster in der Reihenfolge der Themen.
* Rechtshilfe: nur die ausdrücklich eingetragenen Verträge. Zoll-, Steuer- und Abgabenhilfe steht bei „Steuern und Zoll“, die
  Feststellung zu Polen (1924er Vertrag außer Kraft, 10002980) bei „Sonstiges“. Vollziehung von Strafurteilen und Überstellung
  bilden eine Spalte.
* „Zusatz“: Der Langtitel nennt ein Europäisches bzw. das Haager Übereinkommen.
* `umfang.json` kürzt Titel nach 100 Zeichen; solche Titel enden auf der Seite mit „…“.

## Zahlen

| Thema | Länder | Verträge |
|---|---|---|
| Rechtshilfe und Auslieferung | 42 | 166 |
| Steuern und Zoll | 92 | 188 |
| Soziale Sicherheit | 51 | 141 |
| Reisen, Visum und Aufenthalt | 90 | 187 |
| Arbeit und Jugendaustausch | 15 | 22 |
| Luftverkehr | 108 | 157 |
| Straße, Bahn und Schifffahrt | 41 | 172 |
| Investitionen und Handel | 95 | 301 |
| Kultur, Bildung und Forschung | 42 | 149 |
| Polizei und Sicherheit | 39 | 90 |
| Katastrophenhilfe | 19 | 38 |
| Grenze und Gewässer | 9 | 99 |
| Diplomaten und Konsulate | 13 | 59 |
| Sonstiges | 39 | 126 |

146 heutige Staaten (1 690 Verträge), 5 frühere (79), 29 Organisationen (96), EU und Einrichtungen (17), mehrere Partner (13).
Rechtshilfeseite: 163 Verträge in vier Spalten (Zivil 91, Strafsachen 31, Auslieferung 28, Überstellung 14 Einträge), 3 darunter,
22 mehrseitige Übereinkommen (davon 9 zu Zivilsachen, Auswahl). Lean: 164 Einträge.

## Am Text geprüft

* § 3 Abs 1 ARHG (Gegenseitigkeit) wörtlich, § 1 (Vorrang der Verträge); EU-JZG: Hauptstück „Europäischer Haftbefehl“.
* Nachfolgestaaten: Slowenien und Kroatien verglichen (wechselseitiger Verkehr und Auslieferung): derselbe Vertrag mit
  Jugoslawien, angepasst sind Staatsbezeichnungen und einzelne Artikel (etwa Sprachen, Ministerien).
* Der Vertrag über den wechselseitigen rechtlichen Verkehr (1955) ist für Strafsachen mit Ablauf des 31. 12. 1983 außer
  Kraft, daher in der Spalte Zivilsachen.

## Stichprobe gegen das RIS (Nummer, Land, Titel, Fundstelle)

15 Verträge, alle stimmen in Nummer, Land und Titel: 10001291 Russland (BGBl 257/1994), 20005562 Montenegro (428/1980),
20003994 Polen (III 39/2005), 10000349 Russland (21/1960), 10004336 Kanada (77/1981), 20005012 Italien (III 150/2006),
20006075 Lettland (III 160/2008), 10008450 Deutschland (393/1979), 10005266 Bolivien (216/1960), 20006585 Armenien
(III 130/2009), 10009550 Spanien (240/1984), 10011597 Kenia (527/1985), 20001085 Tschechien (III 215/2000), 10008160 Schweiz
(141/1956), 10002625 Kroatien (546/1983). 39 von 40 RIS-Abrufen, 8 s Pause.

## Ergänzt, nicht ergänzt

* Lean: Eintragungen je Spalte eindeutig; die sechs Nachfolgestaaten tragen in jeder Spalte die jugoslawischen Fundstellen.
* Kein Eintrag in `site/gesetzesgruppen.json`: Die Seite „Gleichartige Verordnungen“ zeigte dieselbe Liste ein zweites Mal.
* Keine Fragen (`Fragen/`): Das Modell ist eine Liste; mehr als Nachschlagen beantwortet es nicht.
* Übersichtsseiten Fristen, Altersgrenzen, Meldepflichten, Beträge: nichts, das Paket enthält keine solchen Werte.
* Veröffentlichte Ergebnisse bestehender Module: keine geändert.

## Offen

* Die Themen nach Titelmustern sind grob, vor allem „Investitionen und Handel“, „Grenze und Gewässer“ und „Sonstiges“.
* Die Spalten der Rechtshilfeseite stammen aus Titeln und Langtiteln, die Vertragstexte sind nicht durchgelesen.
* Ob Unionsrecht einen zweiseitigen Vertrag verdrängt, ist nicht geprüft.
* Kein Vollbau, kein Gate, keine Linkprüfung der gebauten Webseite, keine Sichtprüfung am Handy.
* Weitere Themenseiten (Steuern und Zoll, Soziale Sicherheit, Reisen): nur Daten und Markdown (Kopf des Werkzeugs).

## Durchsicht vor dem Merge

* Themen nachgezogen: 34 Einzelzuordnungen (vor allem Investitionsschutz mit gekürztem Titel, bisher „Sonstiges“); Donauschifffahrt bei
  „Straße, Bahn und Schifffahrt“, nukleare Sicherheit bei „Katastrophenhilfe“, Abkommen über den Personenverkehr bei „Reisen“,
  Amateurfunk nicht mehr bei „Straße, Bahn und Schifffahrt“.
* Rechtshilfe: neun mehrseitige Übereinkommen zu Zivilsachen ergänzt (Fundstellen aus dem RIS), Hinweis auf EU-Verordnungen in Zivilsachen,
  Hinweis, warum Serbien nur bei den früheren Staaten steht, und auf den Vertrag mit der Sowjetunion.
* Die erzeugte Lean-Datei heißt `…Liste.lean`: Die Verträge zählen nicht als formalisierte Gruppe, weil ihr Inhalt nicht erfasst ist.

## Gate

Volles Gate am 27. Dezember 2026 auf `a89c872c3`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
