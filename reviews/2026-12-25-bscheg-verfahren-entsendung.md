# Gegenprüfung: BSchEG 1957 (Fassaden, Eigenregie, Überlassung, Rückerstattung, Versicherung, Beitrag, Entsendung), 25. 12. 2026

Grundlage: die gespeicherten RIS-Texte (§§ 1, 5, 7, 10, 11, 12, 12a, 12b, 19 BSchEG samt früheren Fassungen, § 40 Abs 52 BUAG, § 54 ASVG, Gesamtfassung), die Rechtssätze des VwGH zur Norm und eine wiederholte Abfrage bei der Justiz (`BArbSchlwEntschG`: 5 Treffer, `BSchEG`: 0, wie festgehalten). Die Fragen und Signaturen wurden vor den Rümpfen beantwortet. Die Befunde 1a bis 1c sind mit einer Testdatei ausgewertet.

**Ergebnis:** Drei Ergebnisfehler (Beitragspflicht ohne Metalltechnik, Entsendungsabschnitt ohne Anfang und Ende, offene Wertung als Nein), vier irreführende Stellen.

## Klasse 1

* **1a. `BSchEG/Beitragspflicht`: `Fall`, `Beschaeftigung.erfasst`, `beitragspflichtig` kennen § 1 Abs 6 nicht.** § 12 Abs 4 Satz 1 erfasst nur Betriebe, die unter den Geltungsbereich fallen; auf Betriebe mit Gewerbeberechtigung Metalltechnik ist das Gesetz seit 30. 7. 2026 nicht anzuwenden (Ausnahme Abs 7). Für einen Spenglerbetrieb mit Metalltechnik am 9. 12. 2026 sagt `beitragspflichtig` `some .ja`, `Geltung.arbeitErfasst … true false .spengler .sonstige` dagegen `some .nein`. `Anspruch.geltung` gibt für denselben Betrieb „offen“. Gerade die Betriebe des § 40 Abs 52 BUAG haben eine solche Berechtigung. Vorschlag: Eingabe Metalltechnik (ab 30. 7. 2026), ohne festgestellte Rückholung nach Abs 7 `nein` oder `offen`; wie Abs 7 (tätigkeitsbezogen) auf den betriebsbezogenen Beitrag wirkt, als offene Lesart.
* **1b. `BSchEG/Entsendung.abschnittGilt` prüft nicht, ob `tag` in der Entsendung liegt.** Mit `musterFall` (1. 1. 2026 bis 1. 3. 2027) ergibt der 1. 1. 2030 `some .ja`, der 1. 6. 2021 (vor jeder Entsendung) `some .offen`. § 12a gilt für „die Beschäftigung“ der Entsandten; vor `beginn` und nach `ende` ist die Antwort `nein`.
* **1c. `BSchEG/Geltung.arbeitErfasst`: offene Wertung wird zu Nein.** Bei Ergänzungsarbeit steht `abs7 montage == .ja`. Für `.fassadeAnderes 100` ist `abs7` `offen`, das Ergebnis `some .nein`; bei `abs7 = ja` wäre es `offen`. Folgerichtig ist `offen`, solange `abs7` nicht `nein` ist. Ein Satz für diesen Fall fehlt.

## Klasse 2

* **2a. `Geltung.abs7`, `.fassadeStein`; `Fragen/SchlechtwetterVerfahren.frage_stein_zwei_cm`.** Für andere Werkstoffe lässt das Modell offen, ob „Flächengröße von 0,25 m² (Wandschindel)“ für sich genügt. Dann ist auch eine Steinplatte bis 2 cm und höchstens 0,25 m² offen; `.fassadeStein` hat aber keine Fläche und sagt fest `nein`, die Frage ebenso ohne Flächenangabe. Vorschlag: Fläche als Feld, klein und dünn `offen`; in der Frage eine größere Platte nennen.
* **2b. `beitragspflichtig` wendet § 4 Abs 4 auf alle drei Grundlagen an.** Die Auslandsbaustellen stehen nur in § 12 Abs 4 Satz 1. Satz 2 (Eigenregie) nennt nur § 2, Satz 3 (Überlasser) keine der beiden. Überlassung mit `auslandsbaustelle := true` ergibt `nein`, ohne dass dies als Lesart genannt ist.
* **2c. `Rueckerstattung.antragPruefen` ohne Inlandsannahme.** Nach § 4 Abs 4 sind § 8 und § 10 Abs 1 und 2 für Auslandsbaustellen nicht anzuwenden. Die Funktion prüft § 10 Abs 2 und kann `keinHindernis` liefern, wo es keine Rückerstattung gibt. `Hoehe.lean` nennt diese Einschränkung nur für seine eigenen Funktionen; im Kopf oder als Eingabe ergänzen.
* **2d. `Geltung`, Befund „Die Ergänzungsarbeit fällt bei jedem Betrieb heraus“.** `ergaenzungsarbeit_nein` gilt nur ohne Metalltechnik; mit Metalltechnik und Abs-7-Montage ist das Ergebnis `offen` (`ergaenzungsarbeit_metalltechnik`).

## Klasse 3

* **3a. `Rueckerstattung.rueckforderungRechtssatz`, `Nachpruefung`.** 95/08/0007 (X04, X05) knüpft die Rückforderung der ganzen Summe an nicht vorgelegte oder nicht vorhandene Unterlagen. Nicht vorhandene Unterlagen ohne Weigerung haben keine Eingabe (`rueckforderung` gäbe ohne `angabenUnrichtig` null); unter „Nicht modelliert“ nennen.
* **3b. `Entsendung.mindestens`.** `none` bei Beginn bis 31. 3. 2021 folgt § 19 Abs 17 für Entsendungen und Überlassungen. Für § 12a Abs 2 (Arbeitsverhältnis zu einem ausländischen Arbeitgeber ohne Entsendung) passt die Übergangsregel nicht ohne Weiteres; die Lesart fehlt.

## Klasse 4

* **4a.** `Anspruch.lean`: Die Doc-Kommentare zu `Geltung.metalltechnik` und `Geltung.alsWertung` sagen noch, Abs 7 sei nicht modelliert.
* **4b.** `Beitragspflicht.anteilJeSeite`: „Ergebnis in Tausendstelcent mal zwei“ ist falsch; das Ergebnis sind Cent.
* **4c.** `dienstnehmer_nur_vom_tatsaechlichen` und `eigenregie_gueterweg` sind reine Entfaltungen (`rfl`), stehen ohne „ausgewiesen“ und als Schlüsselsätze in der Modultabelle.

## Geprüft ohne Fund

Antworten der übrigen Fragen; Grenzen 2 cm, 0,7 cm, 0,25 m², 60 vH, zwölf und achtzehn Monate, Schalttag; Fassungsgrenzen 1. 4. 2021, 1. 11. 2024, 30. 7. 2026; Antragsfristen des § 40 Abs 52 BUAG samt Wochenende; Anrechnung; § 7 Abs 1 und 2; Monatsgrundlage und Sonderzahlungsdeckel. Die wiedergegebenen VwGH-Rechtssätze stimmen mit den ECLI überein; `verify/zitate_gate.py` meldet zu den neuen Dateien nichts.

## Erledigung

| Befund | Erledigt |
|---|---|
| 1a | `Beitragspflicht.Fall.metalltechnik` und `Fall.ohneMetallausnahme`: ab 30. 7. 2026 `nein`, mit Montage nach Abs 7 `offen` (Lesart); Beispiele in `beitragspflicht_grenze`. |
| 1b | `Entsendung.abschnittGilt`: Tage vor `beginn` oder nach `ende` ergeben `nein`; Beispiele in `abs2_und_voraussetzungen`. |
| 1c | `Geltung.arbeitErfasst`: bei Ergänzungsarbeit `offen`, solange `abs7` nicht `nein` ist; `ergaenzungsarbeit_metalltechnik` ergänzt. |
| 2a | `Montage.fassadeStein` hat eine Fläche; klein und dünn ist `offen`. `stein_grenze` und `frage_stein_zwei_cm` angepasst. |
| 2b | `Fall.inland`: Ausnahme nur für Satz 1, sonst `offen` (Lesart). |
| 2c | `Antrag.auslandsbaustelle`: kein Antragsrecht. |
| 2d | Befundtext in `BSchEG/Geltung.lean` eingeschränkt. |
| 3a | In `BSchEG/Rueckerstattung.lean` unter „Nicht modelliert“. |
| 3b | Lesart in `BSchEG/Entsendung.lean`. |
| 4a, 4b | Doc-Kommentare in `BSchEG/Anspruch.lean` und `BSchEG/Beitragspflicht.lean` berichtigt. |
| 4c | Als „ausgewiesen“ gekennzeichnet und aus der Modultabelle genommen. |

Die zwei Meldungen von `verify/zitate_gate.py` zu `BSchEG/Anspruch.lean` betreffen unveränderte Zitate aus Rechtssätzen.
