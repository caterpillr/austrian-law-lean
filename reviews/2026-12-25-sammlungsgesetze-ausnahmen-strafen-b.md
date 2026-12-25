# Semantisches Review vom 25. Dezember 2026: Sammlungsgesetze Vorarlberg, Kärnten, Wien (Ausnahmen, Pflichten, Strafen)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/VbgSG/Pflichten.lean`, `KtnSG/Pflichten.lean`, `WrSG/Pflichten.lean`, die Teile Vorarlberg, Kärnten und Wien von
`AustrianLawLean/Fragen/SammlungenPflichten.lean`; zum Vergleich die drei Module `Sammlung`.

## Prüfumfang

* Zuerst die drei Gesetzestexte (Fassung 25. 12. 2026), die Fragen ohne Antworten und die Signaturen gelesen und eigene Antworten,
  Grenztage und abweichende Fälle notiert, dann mit dem Modell verglichen.
* § 22 VStG im RIS nachgelesen (`NOR40147707`).
* Kein eigener Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand gerechnet.
* Prüfblatt: die als „ohne Wirkung“ geführten § 8 Vbg, § 8 Ktn und § 9 Wr nachgelesen (keine Abweichung). Rechtsprechung wiederholt
  (Suchwort ‚Sammlungsgesetz‘): Landesverwaltungsgerichte 1 Treffer (VGW-001/003/25424/2014), VwGH Rechtssätze 1 Treffer (1411/66, NÖ), wie angegeben.
* Die Antworten der Fragen zu Vorarlberg, Kärnten (Aberkennung) und Wien und die Zahlen (700, 800, 2 100 Euro; Zuständigkeiten;
  Listen der Ausnahmen) stimmen mit dem Text überein, soweit unten nichts anderes steht. Grenztage Vorarlberg und Wien wie erwartet.

**Funde: Klasse 1: 1, Klasse 2: 5, Klasse 3: 4, Klasse 4: 5.**

| Nr. | Klasse | Stelle | Fund |
|---|---|---|---|
| 1.1 | 1 | `KtnSG.Pflichten.ausnahme` | Antwortet ab 1. 10. 1983; Internet-Ausnahme für 1983 behauptet |
| 2.1 | 2 | `frage_ktn_partei`, Befund `ktn_partei_ohne_bezeichnung_nicht_ausgenommen` | „Ja, Bewilligung nötig“ und „nur“: Nur lit j ist geprüft |
| 2.2 | 2 | `VbgSG.Pflichten.befugnisseRegel` | „wenn nötig“ fehlt: Untersagung bei jedem Missstand |
| 2.3 | 2 | `vbg_verwalter_nur_ultima_ratio` | Name und Docstring sagen mehr als der Satz |
| 2.4 | 2 | Befunde `vbg_ersatzgeldstrafe_ueber_rahmen`, `vbg_verfall_zwingend` | Sätze entfalten nur die Definition; „neben“ und „zwingend“ nicht bewiesen |
| 2.5 | 2 | `frage_vbg_eintritt` | Voraussetzung „öffentliche Veranstaltung“ fehlt in Frage und Antwort |
| 3.1 | 3 | `KtnSG.Pflichten.strafRegel`, `VbgSG.Pflichten.geldstrafeMaxCent` | Subsidiarität nach § 22 Abs 1 VStG fehlt und steht nirgends |
| 3.2 | 3 | `ausnahmeRegel` (`.vereinswerbung`), `verfallRegel` | Voraussetzungen ohne Eingabe |
| 3.3 | 3 | mehrere | Ungelesene Parameter, Identitäten, Konstante |
| 3.4 | 3 | `VbgSG.Pflichten` lit d | Glückstöpfe nicht erwähnt |
| 4.1 bis 4.5 | 4 | Prosa | siehe unten |

## Klasse 1: Falsches Ergebnis

**1.1 `KtnSG.Pflichten.ausnahme` antwortet für Tage, an denen der verwendete Wortlaut nicht gegolten haben kann**
Die Funktion nimmt den 1. 10. 1983 als Geltungsbeginn, und das Beispiel behauptet `ausnahme ⟨1983, 10, 1⟩ (.medium true) = some .ja`, wobei
lit d laut Konstruktor elektronische Post und Internet umfasst. `KtnSG.Sammlung` (Abschnitt „Stichtag“) stellt für genau diese
Bestimmung fest, dass das RIS-Datum 1983 für den heutigen Wortlaut nicht stimmen kann, und antwortet für das ganze Gesetz erst ab
1. 1. 2014. Im Kopf von `KtnSG.Pflichten` wird das nur für § 9 gesagt, für § 2 steht „seit 1. 10. 1983“.
Vorschlag: `ausnahme` ab `KtnSG.Sammlung.geltungsbeginn`, Beispiele auf 31. 12. 2013 und 1. 1. 2014, Kopf anpassen. `behoerde`
(1. 9. 2012) ebenso angleichen oder begründen, warum § 5 früher antworten darf.

## Klasse 2: Behauptung weiter als Modell oder Gesetz

**2.1 Parteisammlung: Aus „lit j greift nicht“ wird „Bewilligung nötig“**
`frage_ktn_partei` antwortet „Ja“, bewiesen ist nur `ausnahme … (.partei true true false) = some .nein`. Der Befund sagt
„Parteisammlungen sind nur bei eindeutig erkennbarer Parteibezeichnung ausgenommen“. § 2 nennt aber weitere, selbständige Ausnahmen.
Gegenbeispiele: Eine Partei sammelt durch postalisch versandte Aufforderungen (lit d) oder unter ihren Mitgliedern (lit e) oder auf
einem geschlossenen Parteifest (lit f): keine Bewilligung, auch wenn lit j nicht erfüllt ist.
Vorschlag: Antwort „Die Parteienausnahme greift nicht; ohne andere Ausnahme des § 2 (etwa schriftliche Aufforderungen, lit d, oder
Sammlung untereinander, lit e) ja.“ Befund: „Die Ausnahme der lit j setzt … voraus.“

**2.2 `befugnisseRegel`: „wenn nötig“ fehlt**
§ 5 Abs 3: Die Behörde kann „die nach der Sachlage erforderlichen weiteren Anordnungen treffen, wenn nötig eine öffentliche Warnung
erlassen und die Weiterführung der Sammlung untersagen“. Das Feld `anordnenWarnenUntersagen` ist bloß `missstaende`; bei
`befugnisseRegel true false .nein` ist es `true`, das Modell erlaubt also Warnung und Untersagung schon bei unerheblichen Missständen
ohne Prüfung der Erforderlichkeit.
Vorschlag: eigenes Merkmal „Warnung bzw. Untersagung nötig“ (`Wertung`) und getrenntes Feld.

**2.3 `vbg_verwalter_nur_ultima_ratio`**
Docstring: „Ein Verwalter setzt erhebliche Missstände voraus, die sich nicht anders beseitigen lassen.“ Der Satz beweist nur
`erheblich = false → .nein`. Weder „nicht anders beseitigen“ (`w = .nein`) noch `missstaende = false` kommen vor.
Vorschlag: Konjunktion um `(befugnisseRegel true true .nein).verwalterEinsetzen = .nein` ergänzen, oder Name und Text enger fassen.

**2.4 Vorarlberger Befunde zum Verfall**
`vbg_ersatzgeldstrafe_ueber_rahmen` folgert aus `70000 < e` durch Entfalten `70000 < e`; dass die Ersatzstrafe *neben* die Strafe nach
Abs 2 tritt, kommt im Satz nicht vor. `vbg_verfall_zwingend` beweist nur, dass Verfall und Ersatzstrafe zusammen `e` ergeben, und nur
für nicht bewilligte (nicht für bestimmungswidrig verwendete) Erträge; „zwingend“ und der Vergleich mit Tirol und Kärnten sind
Aussagen über den Wortlaut, keine des Satzes. Nach AGENTS.md (Abschnitt 3.2) sind solche Sätze als ausgewiesen zu kennzeichnen und
nicht als Schlüsselsatz in Befund und Modultabelle zu führen. Dasselbe gilt für die `rfl`- bzw. Entfaltungssätze hinter den Befunden
in `KtnSG` und `WrSG` (`wr_versuch_nur_erschleichen`, `wr_gericht_geht_vor`): dort im Docstring ausweisen.

**2.5 `frage_vbg_eintritt`**
§ 3 Abs 1 lit h gilt nur für „öffentliche Veranstaltungen“. Die Frage nennt „unser Konzert“, die Antwort nur den Eintrittsersatz; der
Satz setzt `statusOeffentlich = true`. Gegenbeispiel: ein Konzert für geladene Gäste, dann ergibt lit h nichts (allenfalls lit d, wenn
die Teilnehmer „unter sich“ sammeln).
Vorschlag: „öffentliches Konzert“ in die Frage, die Voraussetzung in die Antwort.

## Klasse 3: Kleinere Schwächen des Modells

**3.1 § 22 Abs 1 VStG.** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann
strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“ Vorarlberg und
Kärnten § 9 Abs 1 bestimmen nichts anderes (nur Kärnten Abs 2: „unbeschadet“). `KtnSG.Pflichten.strafRegel` und `geldstrafeMaxCent`
in Vorarlberg haben keine Eingabe dafür (etwa Sammlung als Betrug), während Wien sie führt; weder „Nicht modelliert“ noch das
Prüfblatt (Abschnitt 2) nennen § 22. Vorschlag: mindestens unter „Nicht modelliert“ nennen.

**3.2 Voraussetzungen ohne Eingabe.** `.vereinswerbung verein ueblich` hat keine Eingabe dafür, dass *unterstützende Mitglieder*
angeworben werden (lit i): `.vereinswerbung true .ja` ist `ja`, gleich wofür geworben wird. `verfallRegel true …` trifft nach dem
Parameternamen `nichtBewilligt` auch eine nach § 3 ausgenommene Sammlung, die naturgemäß keine Bewilligung hat; gemeint ist „ohne
die erforderliche Bewilligung“ (Docstring bzw. Name präzisieren).

**3.3 Wirkungslose Parameter und Identitäten** (AGENTS.md: „kein Modell“): `VbgSG.Pflichten.geldstrafeMaxCent` liest weder `_v` noch
`_versuch`, hat keinen Stichtag (anders als die Funktion in `VbgSG.Sammlung`) und keinen Satz, dass der Versuch gleich geahndet wird;
`strafRegel` in Kärnten liest `_versuch` nicht, ebenfalls ohne Satz `strafRegel v true e = strafRegel v false e`. Identitäten:
`rechenschaftGeschuldet`, `beginnZulaessig`, `selbstaendigerVerfallMoeglich`.

**3.4 Vorarlberg lit d** nennt „darunter fallen beispielsweise auch ortsübliche Sammlungen für Glückstöpfe“. Weder Konstruktor noch
„Nicht modelliert“ erwähnen das; wer `.gemeinschaft` mit den Tatsachen eines ortsüblichen Glückstopfs füllt, muss raten, ob
`geschlossen` oder `interessen` gilt.

## Klasse 4: Prosa

* 4.1 `frage_vbg_ersatzstrafe`: Die Frage nennt kein Land. Die Antwort gilt nur für Vorarlberg (Wien 2 100 Euro, Kärnten 800 Euro,
  beide ohne Ersatzgeldstrafe für den verbrauchten Ertrag).
* 4.2 Die Abschnitte „Nicht modelliert“ der Module `VbgSG.Sammlung`, `KtnSG.Sammlung` und `WrSG.Sammlung` sind überholt: Sie führen
  die Ausnahmen im Einzelnen, Zuständigkeit, Ausweise, Aberkennung, Zurückweisung, Verfall, Subsidiarität und weitere Tatbestände
  noch als nicht modelliert. Verweis auf das jeweilige `Pflichten` ergänzen.
* 4.3 `ktn_ueber_bezirk_landesregierung`: „Außerhalb eines Bezirks und einer Gemeinde“ meint „wenn sich die Sammlung weder auf eine
  Gemeinde noch auf einen Bezirk beschränkt“.
* 4.4 `WrSG.Pflichten`: Titel und Modultabelle sagen „§§ 4 bis 9“, § 9 ist nicht modelliert (§§ 4 bis 8).
* 4.5 Unvollständige Listen „Nicht modelliert“: Wien § 5 Abs 1 Satz 2 (Lichtbild) und Satz 4 (Unwirksamerklärung der Legitimation);
  Kärnten § 6 Abs 3 zweiter Teil (öffentliche Kundmachung auf Kosten).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1.1 | behoben: Kärnten antwortet ab 1. 1. 2014, auch die Zuständigkeit |
| 2.1 | Frage und Befund auf lit j beschränkt |
| 2.2 | behoben: „wenn nötig“ als Wertung, Satz `vbg_warnung_nur_wenn_noetig` |
| 2.3 | behoben: Sätze für „erheblich“ und „nicht anders“ getrennt |
| 2.4 | als ausgewiesen gekennzeichnet |
| 2.5 | behoben |
| 3.1 | § 22 Abs 1 VStG unter „Nicht modelliert“ und im Prüfblatt |
| 3.2 | Eingabe „unterstützende Mitglieder“; Parametername und Docstring von `verfallRegel` |
| 3.3 | Geldstrafe Vbg und Identitätsfunktionen entfernt; Unerheblichkeitssätze zum Versuch |
| 3.4 | im Docstring ergänzt |
| 4.1 | behoben |
| 4.2 | Hinweis in den Köpfen |
| 4.3 | behoben |
| 4.4 | behoben |
| 4.5 | ergänzt |
