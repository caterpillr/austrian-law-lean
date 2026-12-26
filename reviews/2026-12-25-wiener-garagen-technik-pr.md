# Semantische Prüfung: Wiener Garagengesetz 2008, zweiter Durchgang

Inoffiziell, keine Rechtsauskunft.

Datum: 25. 12. 2026. Umfang: `AustrianLawLean/WrGarG/{Lage,Lagerung,Parkeinrichtungen,Tankstellen,AbgabeVerfahren}.lean` und
`AustrianLawLean/Fragen/GaragenTechnik.lean`. Methode: zuerst eigene Antworten aus Normtext, Fragen und Signaturen, dann
Vergleich mit den Modellen, zuletzt Kontrolle der Korrekturen aus `reviews/2026-12-25-wiener-garagen-technik.md`. Kein
Lean-Lauf. Rechtsprechung nicht neu abgefragt.

## Klasse 1: verdrehte Ungleichung oder Rundung

Keine gefunden.

## Klasse 2: Widerspruch zum Rechtstext

### 2.1 Die §§ 30 bis 38 gelten für Tankstellen, nicht für den Heizöl-Kanister im Keller
`AustrianLawLean/Fragen/GaragenTechnik.lean`, Zeilen 47 bis 50 (`frage_kanister_keller`); `AustrianLawLean/WrGarG/Lagerung.lean`,
Kopf ab Zeile 4 und `innenZulaessig` (Zeile 111).
§ 1 Abs 1 erfasst nur Anlagen zum Einstellen von Kraftfahrzeugen, kraftbetriebene Parkeinrichtungen und Tankstellen. Die §§ 30
bis 38 stehen im 4. Teil (Tankstellen). Tankstellen sind nach § 2 Abs 16 Anlagen, in denen Kraftstoffe und Heizöle in
Lagerbehältern gelagert, zu Zapfsäulen geleitet und von dort abgefüllt werden. Die Frage nach 50 Litern Heizöl in Kanistern im
Keller beantwortet das Gesetz außerhalb einer solchen Anlage weder mit Ja noch mit Nein. Der Modulkopf nennt die Beschränkung
nirgends.
Vorschlag: Frage auf den Keller eines Tankstellengebäudes stellen und Wien nennen; im Kopf und im Docstring von
`innenZulaessig` sagen, dass alle Regeln des Moduls nur für Tankstellen gelten (andere Lagerungen nicht geprüft).

### 2.2 `befuellungZulaessig` ohne Erdung (§ 46 Abs 2 Satz 2)
`AustrianLawLean/WrGarG/Tankstellen.lean`, Zeilen 230 bis 233. „Die Behälter der Tankfahrzeuge müssen vor dem Anschließen der
Abfüllschläuche wirksam geerdet werden.“ Die Funktion gibt `true` auch ohne Erdung. Auch das Rauchverbot des Abs 4 Satz 2 fehlt.
Beide stehen nicht unter „Nicht modelliert“.
Vorschlag: Eingabe `geerdet` ergänzen; Abs 4 Satz 2 unter „Nicht modelliert“ nennen.

## Klasse 3: überzogen oder unvollständig

### 3.1 `frage_ziviltechniker_vorpruefung`: sicheres Nein zu weit
`Fragen/GaragenTechnik.lean`, Zeilen 34 bis 37. § 15 Abs 1 stellt auf die Eigenschaft als Aufzugsprüfer nach dem Wiener
Aufzugsgesetz 2006 ab, nicht darauf, dass jemand kein Ziviltechniker ist. Ein Ziviltechniker, der auch Aufzugsprüfer ist, darf.
Vorschlag: „Nicht als Ziviltechniker allein; nur, wenn er Aufzugsprüfer im Sinne des Wiener Aufzugsgesetzes 2006 ist.“

### 3.2 `frage_verlorene_parkplaetze`: Reihenhäuser fehlen
`Fragen/GaragenTechnik.lean`, Zeilen 28 bis 31. § 5 nimmt auch Reihenhäuser aus; ein Neubau von Reihenhäusern hat mehr als zwei
Wohnungen.
Vorschlag: „eines Neubaus mit mehr als zwei Wohnungen, der kein Reihenhaus ist“.

### 3.3 `Lage.ausnahme` und `Lage.grundsatz`: Bedeutung von `ja`
`AustrianLawLean/WrGarG/Lage.lean`, Zeilen 94 und 151. `ja` heißt nur, dass Abs 3 (bzw. Abs 1 und 2) nicht entgegensteht. Die
Höhen des Abs 4 und § 5 sind nicht geprüft; im übrigen Bauland ist die Anlage nur „grundsätzlich“ zulässig.
Vorschlag: in beide Docstrings aufnehmen.

### 3.4 § 45 Abs 2 weder modelliert noch als nicht modelliert genannt
`Tankstellen.lean`, Zeilen 203 bis 206. Seit dem Streichen der Identitätsfunktion fehlt die Undichtheit (entleeren, Verwendung
erst nach Dichtheitsprüfung). Außerdem heißt `behaelterUnzulaessig … = false` nur „nicht nach Abs 3“: einwandige unterirdische
Behälter schließen schon § 31 Abs 1 und § 62 Abs 6 aus.
Vorschlag: beides in Docstring bzw. „Nicht modelliert“.

### 3.5 § 33: sonstige Wände bei Z 2 und Z 3
`Lagerung.lean`, Zeilen 181 und 185. Z 2 lit c nennt nur Wände von Gebäuden in nicht brandabschnittsbildender Ausführung und
brennbare Lagerungen, Z 3 verweist nur auf Z 2 lit a und b. Für andere Wände gibt das Modell 25 m.
Vorschlag: im Docstring sagen, dass `sonstigeWandOderLagerung` ab Z 2 nur diese Fälle meint.

## Klasse 4: kleiner

4.1 `Parkeinrichtungen.lean`, Zeile 51: § 20 Abs 2 (Laden von Batterien) fehlt unter „Nicht modelliert“, obwohl der Kopf
§§ 18 bis 20 nennt.
4.2 Mehrere Satznamen sind nicht projektweit eindeutig (AGENTS.md): `flugdach_grenzen`, `stufe_grenzen`, `ausstattung_grenzen`,
`schritte_beispiele`, `sperre_beispiele`, `betrieb_beispiele`, `wesentlich_beispiele`, `abschrift_beispiele`,
`untersagung_beispiele`, `erstattung_beispiele`, `berechtigte_beispiele`, `strafrahmen_grenzen`. Vorschlag: eindeutige Namen.
4.3 Fünf Fragen nennen weder Wien noch das Wiener Garagengesetz verständlich (Vorprüfung, Bauteiltausch, Motor beim Tanken,
Ausgleichsabgabe, Erstattung). Vorschlag: „in Wien“ ergänzen.
4.4 `Tankstellen.lean`, Zeilen 105 und 112: `n = 0` liefert trotz des Hinweises im Docstring ein Ergebnis.

## Korrekturen aus dem ersten Review

Stichprobe im Code: Erdgeschoß, Erstattung bei sinkender Abgabe, getrennte Versickerung, `gleichartigerAustausch`,
`altbewilligung`, Schutzzone, § 38 Abs 2, 6 und 7, unter 300 Litern `none`, Tankfahrzeug und Steuereinrichtung, ausgenommene
Behälter, Prüfung am selben Tag, Prüfungsart, Wertungen in den Untersagungen. Sie stehen im Code.

## Ohne Befund

Eigene Antworten zu Carport, Bauteiltausch, Motor, Fälligkeit (28. 12. 2026) und Dreijahresfrist (offen) stimmen mit dem
Modell. Unter „Nicht modelliert“ nachgelesen: § 55, § 10, § 62 Abs 6 und 7.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Frage auf den Keller bei einer Tankstelle gestellt; Anwendungsbereich im Kopf von `WrGarG/Lagerung.lean`. |
| 2.2 | `befuellungZulaessig` verlangt die Erdung (`geerdet`); Rauch- und Feuerverbot unter „Nicht modelliert“. |
| 3.1, 3.2, 4.3 | Fragen ergänzt (Wien, „nicht als Ziviltechniker allein“, kein Reihenhaus). |
| 3.3, 3.5 | Doc-Kommentare eingeschränkt. |
| 3.4 | § 45 Abs 2 unter „Nicht modelliert“ mit Hinweis zur Bedeutung von `false`. |
| 4.1 | § 20 Abs 2 unter „Nicht modelliert“. |
| 4.2 | Sätze mit Vorsatz `garagen_` umbenannt. |
| 4.4 | `rechtzeitigGeprueft` gibt für `n = 0` `none`. |

## Abschließende Durchsicht

Ein weiterer Durchgang (KI-Agent) hat die Definitionen und Sätze aller fünf Module samt den Korrekturen oben mit dem Text der Bestimmungen
verglichen: kein neuer Fund. Offen bleibt eine Stelle außerhalb dieses Beitrags: `GemeindeAbg.Ausgleichsabgaben.wienAusgleich` rechnet mit der
Höchstgrenze von 25.000 Euro je Stellplatz ohne Stichtag; bis 13. Dezember 2023 waren es nach § 54 höchstens 18.000 Euro.
