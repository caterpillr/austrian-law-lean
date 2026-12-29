# Review: BPBG (Preisbindung), WZG (Barrierefreiheit), Fragen zu Verbraucherpreisen (29. 12. 2026)

## Schritt 1 (ohne Modell)

Nur aus den RIS-Gesamtfassungen vom 29. 12. 2026 (Gesetzesnummern 20012101 und 20010727), vor dem Lesen der Lean-Dateien.

| Fall | Eigene Antwort |
|---|---|
| BPBG a: 100 €, Verkauf 94 € | unzulässig (§ 7 Abs 1: höchstens 5 %), außer § 8 oder § 7 Abs 3 |
| BPBG b: 95 € | zulässig; die Unterschreitung darf aber nicht zu Wettbewerbszwecken angekündigt werden (Abs 2) |
| BPBG c | Ausnahme nur mit Ankündigung „Lagerabverkauf“; Bekanntmachung genau 24 Monate her: nein, ein Tag mehr: ja; Lieferung genau 6 Monate her: nein, ein Tag mehr: ja; nicht bei eigener Preisfestsetzungspflicht. Ohne Nachweis (Abs 4) kann man sich nicht auf die Ausnahme stützen: Beweislast beim Letztverkäufer |
| BPBG d: Bibliothek, −10 % | zulässig, wenn jedermann zugängliche öffentliche oder Schulbibliothek (§ 8 Abs 1 Z 1) |
| BPBG e: Preis 2022, Verkauf 2024 | BPBG 2023; der alte feste Preis gilt als Mindestpreis, solange kein neuer festgesetzt ist (§ 13). Offen: ob die alte Veröffentlichung für die 24 Monate des § 7 Abs 3 („gemäß § 5“) zählt |
| BPBG f: kein Mindestpreis bekannt | Pflicht nach §§ 4, 5; Auskunftspflicht binnen 14 Tagen (§ 6). Eine Rechtsfolge für den Verkaufspreis nennt der Text nicht; § 7 Abs 1 bindet nur an einen festgesetzten Preis |
| WZG a: Website vom 1. 10. 2019 | nach Kundmachung erstveröffentlicht: § 10 Z 1, ab 23. 9. 2019, also ab Veröffentlichung |
| WZG b: Dateien vor 23. 9. 2018 | Büroformate, nicht für laufende Verfahren: ausgenommen (lit a). Andere Inhalte nur als Archiv nach lit i (nach 23. 9. 2019 nicht aktualisiert). Anfragen sind binnen zwei Monaten zu beantworten |
| WZG c: Intranet vom 22. 9. 2019 | ausgenommen bis zur grundlegenden Überarbeitung (lit g); ab 23. 9. 2019 nicht mehr |
| WZG d: Live-Video | ausgenommen (lit c), ohne Bedingung |
| WZG e: Eingang 29. 12. 2026 | Mitteilung an den Rechtsträger (§ 4 Abs 3): zwei Monate, rechnerisch 28. 2. 2027 (ein Sonntag); zur Verschiebung sagt das Gesetz nichts. Eine Beschwerde an die Stelle (§ 5 Abs 1 Z 2) hat keine Frist |
| WZG f: ohne Rechenregel | §§ 1, 6, 7, 8, 9; § 3 Abs 1 und 3; § 5 großteils (Ausnahmen: dreijährlicher Bericht, Zuständigkeit der FFG ohne Verordnung) |

Zählweise: Weder BPBG noch WZG sagen etwas zur Berechnung von „zwei Monaten“, „24 Monaten“ oder „sechs Monaten“ (auch nichts zu Wochenende oder Feiertag). Angenommen: § 902 Abs 2 ABGB (gleich benannter Tag, sonst Monatsletzter); „mehr als“ und „länger als“ heißt strikt danach.

## Befunde

Geprüft gegen `AustrianLawLean/BPBG/Preisbindung.lean`, `AustrianLawLean/WZG/Barrierefreiheit.lean` und `AustrianLawLean/Fragen/Verbraucherpreise.lean`. Nur gelesen, nicht gebaut; Dokumentnummern, Fassungsbeginn und Judikatursuche sind nicht nachgeprüft. Die „…“-Zitate der Normen stimmen wörtlich.

### Klasse 1 (falsches Ergebnis oder fehlende Voraussetzung)

* **K1-1, `preisErlaubt`, `beispielLager`, `frage_lagerabverkauf_offen`:** `verkaufAm` und `Lagerfall.heute` sind zwei unabhängige Daten; die Ausnahme rechnet mit `heute` (15. 9. 2026). Die Fragen übergeben als Verkaufstag den 1. 1. 2026. An diesem Tag ist die Bekanntmachung vom 14. 9. 2024 keine 16 Monate alt, und die Lieferung vom 14. 3. 2026 liegt in der Zukunft. Nach § 7 Abs 3 wäre das `verboten`; `frage_lagerabverkauf_offen` beweist `offen`, und der Fragetext behauptet „mehr als 24 Monate“ und „mehr als sechs Monate“. Vorschlag: nur ein Datum.
* **K1-2, `preisRegel`, `Preisergebnis.verboten`:** § 8 geht nicht ein. Ein zulässiger Verkauf an eine Autorin, eine Bibliothek (−10 %) oder als Mängelexemplar ergibt `verboten` („unzulässig“). Weder Kopf noch Docstring nennen die Annahme „kein Fall des § 8“.
* **K1-3, `geltungsfall`, `preisErlaubt`:** § 2 (deutschsprachige Bücher, E-Books, Musikalien) fehlt als Eingabe und steht auch nicht unter „Nicht modelliert“. Ein fremdsprachiges Buch zu 94 € gilt als `verboten`.
* **K1-4, `hoererscheinZulaessig`:** „zum Eigenbedarf“ (§ 8 Abs 1 Z 2) fehlt. Ein Kauf zum Verschenken mit Hörerschein ergibt `true`.
* **K1-5, `Lagerfall.zeitlich`, Lesart „Monate zurück“:** Der Kopf sagt, am Monatsende lege das Modell die Grenze nicht fest. Es entscheidet aber: `heute` 31. 8. 2026, Lieferung 28. 2. 2026 ergibt `nein`, also `verboten`. Vorwärts gezählt (§ 902 Abs 2 ABGB) enden die sechs Monate am 28. 8.; am 31. 8. liegt die Lieferung länger zurück. Ebenso bei 24 Monaten (Bekanntmachung 28. 2. 2026, `heute` 29. 2. 2028).
* **K1-6, `Inhalt.pflicht`:** lit d, e, f und h fehlen, trotzdem kommt `ja`. Eine Schulwebsite ohne Verwaltungsfunktion, fremde Inhalte nach lit e oder eine Online-Karte gelten als pflichtig. Der Kopf sagt selbst, ihr Fehlen mache die Pflicht nicht sicher; dann darf das Ergebnis nicht `ja` sein (Eingaben ergänzen oder `offen`).
* **K1-7, `antwortInFrist`:** Jede verspätete Antwort ist `offen`, auch eine aus dem Jahr 2030. Eine Wochenend- oder Feiertagsverschiebung kann das Ende nur um wenige Tage verlegen; danach steht die Versäumung fest (`nein`). `offen` gehört nur zwischen die beiden möglichen Enden.

### Klasse 2 (falsche oder unbelegte Aussage)

* **K2-1, `preisRegel`, Lesart „Bekanntmachung“:** § 7 Abs 1 knüpft an den „nach § 4 festgesetzten“ Mindestpreis, nicht an den bekanntgemachten. `nichtGeregelt` bei festgesetztem, nicht bekanntgemachtem Preis ist eine fest verdrahtete Lesart, die der Text so nicht trägt; `offen` wäre vorsichtiger.
* **K2-2, `freiesErmessenZulaessig`:** Der Eigenbedarf wird auch von Verlegern, Importeuren und Buchhändlern verlangt. „für deren Eigenbedarf“ in Z 1 lässt sich auch nur auf die Arbeitnehmer beziehen; die Lesart ist nicht als solche benannt.
* **K2-3, `beispielInhalt`:** Der Docstring sagt „lit j offen gesetzt“, der Code setzt `unverhaeltnismaessig := .nein`. Alle `ja`-Beispiele und `frage_website_neu` hängen an dieser Annahme.
* **K2-4, Kopf WZG „Nicht modelliert“:** „Anwendungsbereich als Eingabe vorausgesetzt“: Eine solche Eingabe gibt es nicht. § 2 Abs 1 (nur Bund und erfasste Einrichtungen, nicht Rundfunk) ist eine stille Annahme.
* **K2-5, Kopf WZG, „lit d (Online-Karten mit Navigationsinhalt)“:** lit d erfasst alle Online-Karten und Kartendienste; die Bedingung (wesentliche Informationen barrierefrei) gilt nur für Navigationskarten.
* **K2-6, Kopf WZG, COVID-19-Hemmung (22. 3. bis 30. 4. 2020):** ohne Fundstelle, steht in keinem der Texte und ist nicht im Code. Streichen oder belegen.
* **K2-7, `frage_website_neu`:** „die Ausnahmen des § 2 Abs 3 greifen hier nicht“ ist nicht bewiesen: lit d, e, f, h sind nicht eingegeben, lit j ist vorausgesetzt, und die Frage nennt keine dieser Annahmen.
* **K2-8, `frage_archiv`:** „zuletzt im Jahr 2019 geändert“ umfasst auch den 24. 9. bis 31. 12. 2019; dann greift lit i nicht. Der Satz rechnet nur den 1. 9. 2019.
* **K2-9, `frage_antwortfrist`:** „Behörde“ ohne Einschränkung; das Gesetz bindet den Bund und Einrichtungen nach § 2 Abs 1, nicht Länder oder Gemeinden. Der Satz beweist nur `ja` am 28. 2., nicht das behauptete „offen“.

### Klasse 3 (Darstellung, Namen, Tests)

* **K3-1, `stichtag2018`:** „§ 2 Abs 3 lit a und b“; er gilt nur für lit a.
* **K3-2, Kopf WZG, Zitat zu lit i:** ohne „weder … noch“ liest es sich als das Gegenteil.
* **K3-3, Beispiele WZG:** kein Grenzfall für lit a am 23. 9. 2018, keiner für lit b (23. 9. 2020), keiner für mobile Anwendungen (23. 6. 2021). Die Beispiele zu § 10 prüfen weder den 23. 9. 2019 selbst noch den 22. 9. 2020, obwohl die Docstrings „ab“ sagen.
* **K3-4, Beispiel zu `altesRecht`:** erste Bekanntmachung 14. 9. 2024; ein Preis nach § 13 war vor dem 1. 1. 2023 veröffentlicht. Die Daten widersprechen sich.
* **K3-5, Modultabellen:** WZG hat keinen nicht-trivialen Satz; `pflicht_nein_bei_ausnahme` ist als Entfaltung ausgewiesen und gehört nicht in die Tabelle. `unterschreitung_bis_5_scharf` beweist nur eine Richtung.
* **K3-6, Kopf WZG „Quellen“:** Die Rechtsprechungssuche nennt die Justiz nicht.

## Ergebnis

Klasse 1: 7, Klasse 2: 9, Klasse 3: 6. So nicht fertig: Vor allem die zwei Daten in `preisErlaubt`, die fehlenden Voraussetzungen und Ausnahmen (§§ 2 und 8 BPBG, § 2 Abs 3 WZG) und die Fristlogik ändern Ergebnisse.

## Erledigung

| Befund | Erledigung |
|---|---|
| K1-1 zwei Daten in `preisErlaubt` | geändert: `preisErlaubt` setzt `heute := verkaufAm`; Fragen auf den 15. 9. 2026 gestellt |
| K1-2 § 8 nicht eingegangen | Kopf „Reichweite (§ 2, § 8)“ und Docstring `preisRegel`: Ergebnis nur für § 7; § 8 gesondert |
| K1-3 § 2 fehlt | Kopf: Anwendungsbereich vorausgesetzt, fremdsprachige Bücher nicht geregelt |
| K1-4 Hörerschein ohne Eigenbedarf | geändert: Parameter `eigenbedarf`, Beispiel mit `false` |
| K1-5 Monatsende | geändert: `vorNMonaten` gibt `offen` im Zielmonat, `ja` davor, `nein` danach; Beispiele 31. 8. 2026 |
| K1-6 lit d, e, f, h fehlen | geändert: Feld `andereAusnahme : Wertung` ohne Voreinstellung; `pflicht` gibt `nein`/`offen` |
| K1-7 späte Antwort immer offen | geändert: `nein` ab 14 Tage nach dem Ende (Lesart), Frühjahr 2020 bleibt `offen` |
| K2-1 `nichtGeregelt` bei fehlender Bekanntmachung | geändert: `offen`, Theorem `ohne_bekanntmachung_offen` |
| K2-2 Eigenbedarf bei Z 1 | Lesart im Docstring benannt |
| K2-3 `beispielInhalt` Docstring | geändert: lit j auf „nein“ gesetzt, Docstring stimmt |
| K2-4 Anwendungsbereich WZG | Kopf: vorausgesetzt, nicht eingegeben, Rechtsträger außerhalb nicht geprüft |
| K2-5 lit d Wortlaut | Kopf: alle Online-Karten; Bedingung nicht geprüft, als Wertung gesetzt |
| K2-6 COVID-Daten ohne Fundstelle | geändert: Fundstelle im Repo genannt, im Text nicht enthalten, nicht am RIS geprüft |
| K2-7 `frage_website_neu` | geändert: Antwort nennt die verneinten Ausnahmen |
| K2-8 `frage_archiv` | geändert: „bis zum 23. September 2019“ |
| K2-9 „Behörde“ | geändert: „Stelle des Bundes (§ 2 Abs 1 WZG)“ |
| K3-1 `stichtag2018` | geändert: nur lit a |
| K3-2 Zitat lit i | geändert: Satz „Archive, die weder … noch …“ |
| K3-3 fehlende Grenzfälle | Beispiele ergänzt: 23. 9. 2018 (lit a), 22./23. 9. 2020 (lit b), 21. 6. 2021 (mobil) |
| K3-4 altes Recht und Daten | geändert: Beispiel mit Bekanntmachung 1. 1. 2020 |
| K3-5 Modultabelle | geändert: `Inhalt.pflicht`, `antwortInFrist` |
| K3-6 Justiz nicht abgefragt | Kopf: „Justiz ist nicht abgefragt“ |

Das Zitat-Gate für den WZG-Text steht noch aus (Leser, `RIS-WANT.md`).
