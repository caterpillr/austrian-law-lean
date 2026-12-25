# Semantisches Review vom 25. Dezember 2026: Wiener Wettengesetz, Bewilligung, Betrieb, Erlöschen, Übergang (vor dem Pull Request)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/WrWettG/Voraussetzungen.lean`, `Erloeschen.lean`, `Betrieb.lean`, `Uebergang.lean`, `AustrianLawLean/Fragen/WettenBewilligung.lean`.

## Prüfumfang

* Zuerst Gesetzestext (§§ 4 bis 10, 14 bis 20, 23, 24, 27, 30, dazu frühere Fassungen), Fragentexte und Signaturen gelesen und eigene
  Antworten und Grenztage notiert, dann mit dem Modell verglichen.
* Zusätzlich aus dem RIS: §§ 6, 8, 18, 24 zu früheren Stichtagen, §§ 11, 17, 20, 22, 26a, 28.
* VwGH-Abfragen zu § 27 (6 Treffer), § 23 (46, 10 gesehen) und § 19 wiederholt.
* `tools/zitate.py` für die vier Module: ohne Fehler. Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand
  gerechnet.

**Funde: Klasse 1: 4, Klasse 2: 5, Klasse 3: 2, Klasse 4: 3.**

## Klasse 1: Falsches Ergebnis

**1.1 Die Trafik-Ausnahme gilt im Modell schon vor ihrer Einführung**
`Voraussetzungen.lean`, `unterlagenErfuellt`, `natuerlichePerson`, `juristischePerson`.
§ 6 Abs 6 steht in der Fassung vom 1. 3. 2019 und vom 6. 8. 2019 nicht, erst in der Fassung ab August 2019 (RIS, abgefragt am 8. 8. 2019).
`natuerlichePerson ⟨2019,3,1⟩ musterPerson { musterUnterlagen with eignungFestgestellt := .nein } .ja` ergibt `some .ja`, richtig ist `.nein`.
Vorschlag: die Ausnahme erst ab dem 7. 8. 2019 wirken lassen, mit Beispiel zu beiden Seiten, und den Geltungsbeginn im Kopf nennen.

**1.2 Zutrittskontrolle auch gegen die ausgenommene Trafik**
`Betrieb.lean`, `anordnungMoeglich`.
§ 19 Abs 8 nimmt die begünstigten Tabakbetriebe ausdrücklich auch von Abs 9 aus („Abs. 2 bis 7 und 9 nicht“). Die Funktion kennt die Ausnahme
nicht: `anordnungMoeglich ⟨2026,1,1⟩ 2 = some true` auch für eine Trafik, die alle Bedingungen erfüllt.
Vorschlag: Parameter wie in `Spielerschutz.ausnahmeGilt` (Ergebnis dann dreiwertig) mit Beispiel.

**1.3 Am 14. November 2016 erst `offen`, dann doch `nein`**
`Uebergang.lean`, `altDarfAusueben`, `vorlage`.
Für eine Vorlage lässt das Modell offen, ob die Frist am 14. 11. endet. Ist am 14. 11. noch nichts vorgelegt, antwortet es trotzdem `.nein`
(so auch das Beispiel `{ musterAlt with reglementVorgelegt := none } ⟨2016,11,14⟩`). Läuft die Frist an diesem Tag noch, ist die Berechtigung
noch nicht erloschen: richtig `some .offen`.
Vorschlag: am Stichtag 14. 11. ohne Vorlage `offen`; Beispiel und Docstring von `ohne_vorlage_erloschen` anpassen (ab dem 15. 11.).

**1.4 Ein nachgereichter Bonitätsnachweis läuft im Modell nie ab**
`Erloeschen.lean`, `bonitaetAbgelaufen`.
`{ musterStand with neuerNachweisAm := some ⟨2026,6,1⟩ }` ist bis zum Ende der Befristung nicht erloschen, auch wenn der neue Nachweis selbst
nur bis 31. 12. 2026 gilt; § 8 Abs 1 lit d gilt für ihn ebenso.
Vorschlag: `bonitaetBis` als Ende des zuletzt rechtzeitig vorgelegten Nachweises fassen (ohne eigenes Feld `neuerNachweisAm` mit unbekanntem
Ende) oder das Ende des neuen Nachweises als Feld führen; mindestens unter „Nicht modelliert“ nennen und dann `none` statt `some false`.

## Klasse 2: Irreführend oder überzogen

**2.1 § 24 Abs 7 gilt nicht erst seit dem 1. September 2020**
`Betrieb.lean`, Kopf „Geltungsbeginn“, `z14Zulaessig`.
Abs 7 steht schon in der Fassung ab August 2019 (abgefragt am 8. 8. 2019 und 1. 1. 2020, gleiche Novelle wie § 8 Abs 2 lit f); am 1. 9. 2020
kamen Abs 8 und 9 dazu. Das Modell gibt für Tattage vom 7. 8. 2019 bis 31. 8. 2020 `none` und behauptet „Abs 7 ist neu“.
Vorschlag: Grenze 7. 8. 2019, Kopf und Beispiel berichtigen.

**2.2 § 8 Abs 1 gilt in dieser Fassung nicht erst seit dem 7. Jänner 2019**
`Erloeschen.lean`, Kopf „Geltungsbeginn“, `erloeschenGeltungAb`, `erloschen`.
§ 30 Abs 4 schiebt nur § 8 Abs 2 lit a auf; Abs 6 setzt das Übrige mit der Kundmachung in Kraft. Die Fassung zum 1. 8. 2018 hat Abs 1 lit a bis e
schon im heutigen Wortlaut. Gleiches gilt für Abs 2 lit b und c.
Vorschlag: `erloschen` ab 7. 7. 2018, Kopf berichtigen; lit a in `entziehungAbcf` bleibt beim 7. 1. 2019.

**2.3 „Die Funktionen geben davor `none`“ trifft nicht zu**
`Betrieb.lean` (und Kopf von `Voraussetzungen.lean`).
Ohne Stichtag, aber an eine spätere Fassung gebunden sind:
`juristischeVerantwortung` (Abs 8 und 9 erst ab 1. 9. 2020; liefert `strafePflicht` auch für frühere Taten), `beauftragteWirksam` (die Fassung
von 2017 hat keinen § 24 Abs 5) und `wettscheinVollstaendig` (lit h fehlt in der Fassung von 2017; ein damals vollständiger Wettschein ergibt
`false`). In `Voraussetzungen.lean` haben `persoenlich`, `staettenAbgedeckt`, `antragZiffern` und `neuerlicheEignungNoetig` keinen Stichtag.
Vorschlag: die drei Funktionen in `Betrieb.lean` mit Tag und `Option`; im Übrigen den Satz im Kopf einschränken.

**2.4 „Längstens“ wird zu „darf“**
`Uebergang.lean`, `altDarfAusueben`, `bewilligung2016DarfAusueben`.
§ 27 Abs 1 und 6 setzen eine Obergrenze. Entziehung, Zurücklegung oder ein abgelaufener Bonitätsnachweis (§ 8, die alte Berechtigung gilt nach
Abs 1 Satz 2 als Bewilligung) bleiben unberücksichtigt, die Antwort ist dennoch `.ja` bzw. `true`.
Vorschlag: im Namen oder Docstring „steht nach § 27 nicht entgegen“ sagen (wie bei `vermittlungsbedingung`).

**2.5 `bescheid_zu_spaet` behauptet allgemein, beweist ein Datum**
`Betrieb.lean`, Docstring und `## Befunde`.
Der Satz zeigt nur Verfügung 2. 3. 2026, Bescheid 3. 4. 2026; dort verschiebt sich nichts. „Keine Frist, die über den nächsten Werktag
hinausreicht“ und „wenn der Monat samt Verschiebung abgelaufen ist“ sind nicht bewiesen.
Vorschlag: allgemeinen Satz (Bescheid nach dem verschobenen Ende ergibt `some .nein`, ohne COVID-Zeit) oder den Text auf das Beispiel kürzen.

## Klasse 3: Unvollständig

**3.1 § 18 Abs 2 ab 2019 statt ab 2016**
`Betrieb.lean`, `unentgeltlicheZugabeErlaubt`.
Der Wortlaut steht gleich in der Fassung von 2017 und vom 1. 8. 2018; § 30 Abs 4 nennt nur § 18 Abs 3. Die Grenze kann auf den 14. 5. 2016.

**3.2 § 18 Abs 3 fehlt, auch unter „Nicht modelliert“**
`Betrieb.lean`. Erreichbarkeit und Anwesenheit einer verantwortlichen Person während der Betriebszeiten sind weder modelliert noch genannt, obwohl
Kopf und Modultabelle § 18 führen.

## Klasse 4: Kleinere Punkte

* `Uebergang.lean`: VwGH 16. 3. 2018, Ro 2018/02/0001 (unter den sechs Treffern) nennt den 13. Mai 2016 als Tag des Inkrafttretens; der Kopf sagt
  14. Mai (RIS) und erwähnt die abweichende Angabe nicht.
* `frage_beschlagnahme`: Die Frage spricht von der Polizei. Dass auch die vorläufige Beschlagnahme durch Organe der öffentlichen Aufsicht eine
  „Verfügung nach Abs. 2“ mit Monatsfrist ist, ist eine Annahme und gehört genannt.
* Prüfblatt der Arbeit: „2019: ohne Abs 7-9“ bei § 24 und die fehlende frühere Fassung bei § 6 Abs 6 sind zu berichtigen (1.1, 2.1). Die
  Einordnungen zu §§ 22 und 28 treffen zu; § 26a ist ein Verweis mit Rechtsfolge (WiEReG) und sollte eher „nicht modelliert“ heißen.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1.1 | Trafik-Ausnahme erst ab 7. August 2019 (`Voraussetzungen.trafikAusnahmeAb`, am RIS geprüft), Beispiele beidseits. |
| 1.2 | `Betrieb.anordnungMoeglich` hat die Trafik-Ausnahme als Wertung und ein dreiwertiges Ergebnis. |
| 1.3 | `Uebergang.altNach27` ist am 14. November 2016 ohne Vorlage `offen`, ab dem 15. `nein`. |
| 1.4 | Neues Feld `neuerNachweisBis`: auch der neue Nachweis läuft ab. |
| 2.1 | § 24 Abs 7 ab 7. August 2019, Abs 8 und 9 ab 1. September 2020. |
| 2.2 | § 8 Abs 1 ab 7. Juli 2018; Abs 2 lit a bis c ab 14. Mai 2016 (in der Sache gleich), lit f ab 7. August 2019. |
| 2.3 | `juristischeVerantwortung`, `wettscheinVollstaendig` und `beauftragteWirksam` haben Stichtag und `Option`; die Köpfe nennen die Bausteine ohne Stichtag. § 24 Abs 5 steht entgegen dem Befund schon in den Fassungen von 2017 und 2018, daher ab 14. Mai 2016. |
| 2.4 | Umbenannt in `altNach27` und `bewilligung2016Nach27`; Docstrings: nur „§ 27 steht nicht entgegen“. |
| 2.5 | `bescheid_zu_spaet` ist jetzt allgemein (außerhalb der COVID-19-Zeit) bewiesen. |
| 3.1 | § 18 Abs 2 ab 14. Mai 2016 (Wortlaut 2017 gleich). |
| 3.2 | § 18 Abs 3 steht unter „Nicht modelliert“. |
| 4 | Ro 2018/02/0001 im Kopf von `Uebergang`; die Frage zur Beschlagnahme nennt die Anordnung des Magistrats. |
