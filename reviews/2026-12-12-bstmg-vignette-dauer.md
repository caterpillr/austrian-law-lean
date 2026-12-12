# Semantisches Review vom 12. Dezember 2026: BStMG/Vignette, Dauer der Gültigkeit jeder Vignette (§ 11 Abs 1)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3 (besonders 3.2: Äquivalenz zum
Gesetzestext, Wortlauttreue, „ausgewiesen“, Nicht-Leerheit). Gegenstand ist ein Commit mit Änderungen an zwei Dateien:

* `AustrianLawLean/BStMG/Vignette.lean`: neuer Abschnitt „Dauer der Gültigkeit für jede Vignette (§ 11 Abs 1)“ mit
  `Vignette.tage` und den Sätzen `erster_le_letzter`, `gueltigAm_iff_tage`, `tage_zehntages_eintages`, `tage_zweimonats`,
  `tage_zweimonats_grenzen`, `zweimonats_ende_monoton`, `zweimonats_gleiches_ende`, `tage_jahresvignette`,
  `lesarten_weichen_ab_gdw_gueltig`, `wortlaut_strenger_gueltig` samt Beispielen; im Kopf ein neuer Befund („Wie lange
  jede Vignette gilt“), Annahme (5) umgeschrieben, ein Absatz unter `## Rechtsprechung`.
* `AustrianLawLean/Fragen/Maut.lean`: drei neue Fragen (`frage_zweimonatsvignette_jahreswechsel`,
  `frage_zweimonatsvignette_mindestens_60_tage`, `frage_jahresvignette_schaltjahr`).

Keine Datei außer diesem Bericht geändert, kein Commit. Klassen wie im Auftrag: 1 = falsche Rechtsaussage oder falscher
Satz, 2 = Prosa sagt mehr, als bewiesen ist, oder eine Annahme fehlt, 3 = fehlende Abdeckung oder Beispiele,
4 = Wortlaut und Darstellung.

## Gesamturteil: committen: ja (nach den kleinen Prosa-Korrekturen unten, keine davon blockiert)

**Kein Fund der Klasse 1.** Das Modell von § 11 Abs 1 ist unverändert und stimmt mit dem RIS-Text überein; alle
Tageszahlen in Sätzen, Docstrings, Kopf und Fragen habe ich von Hand nachgerechnet und, wo sie nicht schon per `decide`
bewiesen sind, in einer Testdatei mit `#eval` bestätigt. Die Schranken 60 und 63 der Zweimonatsvignette sind scharf und
beidseitig mit Beispielen belegt, die Formel 427/428 der Jahresvignette ist exakt (kein Schrankenpaar) und an einem
Gemeinjahr (2027), einem Schaltjahr (2028) und einem Jahrhundertjahr ohne Schalttag (2100) vorgeführt. Die Annahmen
`hd`, `h2000` und `hk` sind dort, wo sie stehen, nötig (Gegenbeispiele unten), mit einer Ausnahme
(`gueltigAm_iff_tage`, Fund 4.1). Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 6.

## Prüfachse 1: § 11 Abs 1 BStMG gegen das Modell

RIS-Abfrage am 12. Dezember 2026 (`tools/ris.py "Bundesstraßen-Mautgesetz 2002" § 11`): Dokumentnummer `NOR40272738`,
der Wortlaut von Abs 1 stimmt Wort für Wort mit dem Zitat im Dateikopf überein. Damit ist auch die Angabe im neuen Absatz
unter `## Rechtsprechung` („§ 11 BStMG hat am 12. Dezember 2026 dieselbe Dokumentnummer“) bestätigt. Die Angaben zur
VwGH-Judikatur (24 Rechtssätze, der jüngste Ra 2026/06/0105 vom 10. Juli 2026) habe ich nicht erneut abgefragt (Auftrag:
nur § 11 im RIS); sie decken sich mit den älteren Angaben im selben Kopf (Abfrage vom 10. Dezember 2026, „keiner nach dem
10. Juli 2026“).

`Vignette.letzterTag` (unverändert) gegen den Wortlaut:

| Satz | Wortlaut | Modell | Urteil |
| --- | --- | --- | --- |
| 1 | „Gültigkeit von einem Kalenderjahr … auch im Dezember des Vorjahres und im Jänner des Folgejahres“ | `jahresvignette k` beginnt am 1. 12. `k-1`, endet am 31. 1. `k+1` | stimmt; 31 + 365/366 + 31 = 427/428 Tage |
| 2–4 | „Zeitraum von zwei Monaten“, Ende „mit Ablauf jenes Tages, der durch sein Tagesdatum dem ersten Gültigkeitstag entspricht“, fehlt er „im zweiten Monat“: Monatsletzter | `plusMonate d 2` (Klemmregel), Endtag eingeschlossen | stimmt mit dem Wortlaut; dass damit zwei Monate und ein Tag berechtigt sind, ist die schon im Kopf als Lesart ausgewiesene Folge des Wortlauts (Befund `zweimonats_ende`) |
| 5 | „während zehn aufeinanderfolgender Kalendertage“ | erster Tag + 9 | stimmt |
| 6 | „Gültigkeit von einem Kalendertag“ | erster Tag | stimmt |

Die Lesart der Zweimonatsvignette ist im neuen Kopf-Befund ausdrücklich genannt („für die Zweimonatsvignette mit der
Lesart des Befunds oben“). Sie deckt sich auch mit Punkt 1.5.2 der Mautordnung, den der Kopf zitiert (Beginn
30. November 2026, „längstens jedoch bis 30.1.2027“, das ergibt 62 Tage mit beiden Endtagen).

**Nachgerechnet (von Hand, beide Endtage mitgezählt):**

* Zweimonatsvignette ab 28. 12. 2026: Ende 28. 2. 2027 (Satz 3), 4 + 31 + 28 = 63. Ab 29., 30., 31. 12. 2026: Ende
  ebenfalls 28. 2. 2027 (Satz 4), 62, 61, 60. Stimmt mit `zweimonats_gleiches_ende` und der Frage
  `frage_zweimonatsvignette_jahreswechsel`.
* Ab 1. 7. 2027: Ende 1. 9. 2027, 31 + 31 + 1 = 63. Ab 1. 12. 2026: Ende 1. 2. 2027, 31 + 31 + 1 = 63 (Enddatum per
  `#eval` bestätigt, im Satz nicht enthalten, Fund 3.2). Ab 31. 12. 2027: Ende 29. 2. 2028, 1 + 31 + 29 = 61. Ab
  1. 10. 2026: Ende 1. 12. 2026, 31 + 30 + 1 = 62 („liegt dazwischen“: stimmt, `#eval` 62). Weitere Stichproben: ab
  31. 7. 2027 Ende 30. 9., 62; ab 29. 12. 2027 Ende 29. 2. 2028, 63.
* Jahresvignette 2027: 1. 12. 2026 bis 31. 1. 2028, 31 + 365 + 31 = 427. 2028: 31 + 366 + 31 = 428 (mit 29. 2. 2028).
  2100 (durch 100, nicht durch 400 teilbar, kein Schaltjahr): 427. Zusätzlich per `#eval`: 2400 ergibt 428, 2001
  ergibt 427.

**Annahmen nötig (Gegenbeispiele per `#eval`):** `hk : 2001 ≤ k` in `tage_jahresvignette` ist nötig, weil
`Grundlagen.Datum.toTag` vor 2000 abschneidet: im Modell ist `(jahresvignette 2000).tage = 63`. `hd` in
`erster_le_letzter` ist nötig: eine Jahresvignette mit dem ungültigen ersten Tag ⟨2026, 12, 400⟩ hat `tage = 28`, eine
Zweimonatsvignette ab ⟨1999, 12, 31⟩ hat `tage = 0` (hier wirkt `h2000`).

## Prüfachse 2: Prosa gegen Lean

Die Sätze sagen, was die Docstrings sagen, mit den unten genannten Ausnahmen. Richtungstest: `60 ≤ tage ∧ tage ≤ 63`
heißt „mindestens 60, höchstens 63“, wie im Text; `zweimonats_ende_monoton` hat `le a b` (nicht streng) als Annahme und
`≤` als Schluss, das ist „ein späterer Beginn ergibt nie ein früheres Ende“, wie im Text (schwach monoton, kein „später“
behauptet, `zweimonats_gleiches_ende` zeigt die Gleichheit). `h2000` steht in `zweimonats_ende_monoton` nur für `a`; für
`b` folgt es aus `le a b`, der Docstring („für gültige erste Gültigkeitstage ab 2000“) stimmt. Die beiden `_gueltig`-Sätze
sind reine Einsetzungen von `erster_le_letzter` in `lesarten_weichen_ab_gdw` und `wortlaut_strenger`, als solche
beschrieben. Annahme (5) im Kopf („`lesarten_weichen_ab_gdw_gueltig` und `wortlaut_strenger_gueltig` kommen ohne sie
aus“) stimmt; für `erfasst_wortlaut_iff`, `lesarten_gleich_sonst`, `bruecke_zwei_preise` und `gilt_am_ersten_tag` gibt
es keine `_gueltig`-Fassung, das wird auch nicht behauptet.

Fragen: Alle drei beginnen mit „Ja“ und sind durch den Satz gedeckt. Die erste nennt die Annahme zum ersten
Gültigkeitstag, die zweite die Annahmen `hd`/`h2000` („im Modell“, gültiges Datum ab 2000). Zur dritten siehe Fund 4.4.

### Klasse 1

Kein Fund.

### Klasse 2

* **2.1 `zweimonats_gleiches_ende` (Docstring, letzter Satz): Verallgemeinerung ohne Satz.** „Die Wahl des ersten
  Gültigkeitstags in den letzten Tagen eines Monats, dessen übernächster Monat kürzer ist, kostet also Tage.“ Bewiesen
  ist das nur für Dezember 2026 (vier konkrete Daten, `decide`). Die allgemeine Aussage ist richtig (sie folgt aus der
  Klemmregel in `plusMonate`: liegt der Tag über der Länge des übernächsten Monats, ist das Ende dasselbe wie beim Beginn
  am Tag gleich dieser Länge, der Beginn aber später), aber kein Satz zeigt sie, und das „also“ stellt sie als Folge des
  Beispiels dar. Vorschlag: entweder „etwa ebenso ab 31. Juli (Ende 30. September)“ und „im Beispiel“ statt „also“, oder
  ein kurzer allgemeiner Satz, z. B. für gültiges `d` ab 2000 mit
  `tageImMonat (plusMonate d 2).jahr (plusMonate d 2).monat < d.tag` gilt
  `({ typ := .zweimonats, erster := d } : Vignette).letzterTag = ({ typ := .zweimonats, erster := { d with tag := tageImMonat … } } : Vignette).letzterTag`
  und damit weniger `tage`.

### Klasse 3

* **3.1 Beispiel zu `gueltigAm_iff_tage` belegt nur die Hälfte seines Docstrings.** Der Docstring sagt: die
  Zehntagesvignette ab 1. 12. 2026 „berechtigt am 10. Dezember (Tag 10 von 10), am 11. Dezember nicht mehr“. Das
  `example` beweist nur `gueltigAm (tagNr 2026 12 10) = true` (Richtung `.2`); der 11. Dezember kommt nicht vor (er steht
  nur im älteren Beispiel bei `zweimonats_ende`, dort ohne den neuen Satz). Vorschlag: ein zweites Konjunkt
  `… .gueltigAm (tagNr 2026 12 11) = false`, abgeleitet über `(gueltigAm_iff_tage …).1` (Kontraposition) oder einfach
  per `decide`, oder den Halbsatz streichen. Kein `example` wendet `tage_zehntages_eintages` an; der Satz hat keine
  Annahmen und ist ausgewiesen, ein Einzeiler (z. B. die Zehntagesvignette ab 1. 12. 2026 hat `tage = 10`) würde die
  Vorgabe „jeder allgemeine Satz mit Beispiel“ erfüllen.
* **3.2 `tage_zweimonats_grenzen` (Docstring): Enddatum für den Beginn 1. 12. 2026 nicht im Satz.** Der Docstring nennt
  „ebenso ab 1. Dezember 2026 bis 1. Februar 2027“; der Satz enthält dafür nur `tage = 63`, nicht
  `letzterTag = tagNr 2027 2 1` (für die anderen drei Beginne stehen beide Konjunkte). Die Aussage stimmt (`#eval`),
  Vorschlag: das Konjunkt ergänzen.

### Klasse 4

* **4.1 `gueltigAm_iff_tage`: reine Entfaltung, nicht ausgewiesen, Annahmen überflüssig.** Der Satz gilt für **jede**
  Vignette ohne `hd` und `h2000`: Ich habe ihn in einer Testdatei ohne beide Annahmen bewiesen (derselbe Beweis ohne die
  Zeile `have h := erster_le_letzter …`: `simp only [Vignette.gueltigAm, Vignette.tage, …]; omega`). Ist
  `letzterTag + 1 < erster`, sind beide Seiten falsch (`tage = 0`). Er entfaltet also nur `Vignette.gueltigAm` und
  `Vignette.tage`; „ohne Lücke“ ist schon die Intervallform von `gueltigAm`. Docstring („für jeden gültigen ersten
  Gültigkeitstag ab 2000“) und Kopf-Befund („Die Vignette berechtigt an diesen Tagen ohne Lücke“) stellen ihn als
  Ergebnis dar. Vorschlag: Annahmen streichen (der Satz wird allgemeiner, die Aufrufer im Beispiel vereinfachen sich)
  und „**Ausgewiesen:** folgt unmittelbar aus den Definitionen `Vignette.gueltigAm` und `Vignette.tage`“ ergänzen.
* **4.2 „Gültigkeit“ gegen „berechtigt“ bei der Jahresvignette (Abschnittstitel, `## Rechtsprechung`).** § 11 Abs 1
  Satz 1 trennt die „Gültigkeit von einem Kalenderjahr“ von der Berechtigung „auch im Dezember des Vorjahres und im
  Jänner des Folgejahres“, und § 11 Abs 5 Satz 2 verwendet „Gültigkeitsdauer (Abs. 1 erster Satz)“ für das Kalenderjahr
  (RIS-Text, `NOR40272738`). Der neue Abschnitt heißt „Dauer der Gültigkeit für jede Vignette“, der Absatz unter
  `## Rechtsprechung` spricht von der „Dauer der Gültigkeit“, gezählt werden aber die Tage, an denen die Vignette
  *berechtigt* (bei der Jahresvignette 427/428, nicht 365/366). Die Sätze und der Kopf-Befund sagen richtig „berechtigt“.
  Vorschlag: Titel etwa „Wie viele Tage jede Vignette berechtigt (§ 11 Abs 1)“ oder ein Halbsatz, dass bei der
  Jahresvignette die gesetzliche „Gültigkeitsdauer“ (Abs 5) das Kalenderjahr ist. (Dass das Modell den 1. Dezember des
  Vorjahres „ersten Gültigkeitstag“ der Jahresvignette nennt, steht schon vor diesem Commit im Docstring von
  `Vignette`; der Kopf diskutiert die Trennung selbst bei den Lesarten.)
* **4.3 `Vignette.tage` (Docstring): „§ 11 Abs 1: die Gültigkeit endet „mit Ablauf“ des letzten Tages“.** „Mit Ablauf“
  steht nur in Satz 3 und 4 (Zweimonatsvignette); Satz 1, 5 und 6 sagen „im Dezember … im Jänner“, „während zehn
  aufeinanderfolgender Kalendertage“, „von einem Kalendertag“. Vorschlag: „(§ 11 Abs 1; bei der Zweimonatsvignette
  endet die Gültigkeit nach Satz 3 und 4 „mit Ablauf“ des letzten Tages)“.
* **4.4 `frage_jahresvignette_schaltjahr` und `frage_zweimonatsvignette_mindestens_60_tage`: Annahmen nicht
  vollständig genannt.** Die Jahresvignetten-Frage sagt „Allgemein: 427 Tage, im Schaltjahr 428
  (`tage_jahresvignette`)“, ohne die Annahme des Satzes `2001 ≤ k` (im Modell technisch: die Tageszählung beginnt 2000;
  `(jahresvignette 2000).tage` ergibt im Modell 63). Rechtlich stimmt die Aussage für jedes Jahr, der Hinweis „(im
  Modell ab 2001)“ genügt. Beiden Fragen fehlt die Annahme, die `frage_zweimonatsvignette_jahreswechsel` und der
  Docstring von `tage_zweimonats` nennen: gezählt wird ab dem ersten Gültigkeitstag als ganzem Tag; wann eine gekaufte
  digitale Vignette wirksam wird, ist nicht modelliert (Kopf, `## Nicht modelliert`). Auch der neue Kopf-Befund „Wie
  lange jede Vignette gilt“ nennt sie nicht. Vorschlag: je ein Halbsatz.
* **4.5 Einleitung des Abschnitts: Annahmen pauschal.** „Die folgenden Sätze gelten für jeden gültigen ersten
  Gültigkeitstag ab dem Jahr 2000 (Annahmen `hd` und `h2000` …)“; `tage_zehntages_eintages` hat keine Annahmen,
  `tage_jahresvignette` hat `hk : 2001 ≤ k` statt `hd`/`h2000` (gleichwertig für `jahresvignette k`), und nach 4.1
  braucht `gueltigAm_iff_tage` keine. Nicht falsch (die Sätze gelten auch dort), aber ungenau. Vorschlag: „die meisten
  Sätze setzen … voraus; die Jahresvignette ab dem Kalenderjahr 2001“.
* **4.6 `lesarten_weichen_ab_gdw_gueltig` (Docstring): „jetzt für jede …“.** Das „jetzt“ beschreibt die Entstehung,
  nicht die Aussage. Vorschlag: „für jede Zehntages-, Zweimonats- oder Jahresvignette …“.

## Hinweise (keine Funde dieses Commits)

* **Jahresvignette mit beliebigem ersten Tag.** `Vignette` lässt `typ := .jahres` mit jedem `erster` zu;
  `letzterTag` rechnet dann `tagNr (erster.jahr + 2) 1 31`. Eine Jahresvignette mit erstem Tag 15. 3. 2027 hat im Modell
  `tage = 689`. Die neuen allgemeinen Sätze (`erster_le_letzter`, `gueltigAm_iff_tage`) quantifizieren auch über solche
  Werte; sie bleiben richtig, und `tage_jahresvignette` beschränkt sich zu Recht auf `jahresvignette k`. Wer später über
  alle Jahresvignetten spricht, sollte `erster = ⟨k-1, 12, 1⟩` als Annahme führen oder den Typ einschränken. Schon vor
  diesem Commit so.
* **`site/module.md`:** Die Zeile zu `BStMG/Vignette.lean` nennt die neuen Sätze nicht; beim Integrieren etwa
  `erster_le_letzter`, `tage_zweimonats` und `tage_jahresvignette` ergänzen (nicht Teil des geprüften Diffs).
* **Link-Prüfung:** `hd`, `h2000`, `hk`, `k` und `plusMonate d 2` in Code-Schrift erfüllen nicht die Namensform, die
  `site/build.py` auflöst (`NAMENSFORM`), und brauchen keinen Eintrag in `site/code-ohne-api.txt`; alle übrigen Namen in
  Code-Schrift sind Deklarationen (`Vignette.tage`, `Vignette.letzterTag`, `Grundlagen.Datum.toTag`,
  `Grundlagen.Datum.monate_laenge`, `Grundlagen.Datum.plusMonate_mono` und die neuen Sätze).

## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 `zweimonats_gleiches_ende`, Verallgemeinerung ohne Satz | Neuer allgemeiner Satz `zweimonats_klemmung` (fehlt das Tagesdatum im zweiten Monat, endet die Vignette wie die ab dem Tag desselben Monats mit der Länge des zweiten Monats), mit Beispiel 31. gegen 30. Juli 2027 (Ende 30. September); der Docstring von `zweimonats_gleiches_ende` verweist nur noch darauf, der Kopf-Befund nennt den Satz. |
| 3.1 Beispiel zu `gueltigAm_iff_tage` halb, kein Beispiel zu `tage_zehntages_eintages` | Beispiel beweist jetzt auch den 11. Dezember (`false`, über den Satz); neues `example` zu `tage_zehntages_eintages` (Zehntagesvignette ab 1. 12. 2026, Eintagesvignette am 5. 12. 2026). |
| 3.2 `tage_zweimonats_grenzen`, Ende für den Beginn 1. 12. 2026 fehlt | Konjunkt `letzterTag = tagNr 2027 2 1` ergänzt. |
| 4.1 `gueltigAm_iff_tage` reine Entfaltung | Annahmen `hd`, `h2000` gestrichen, Docstring „Ausgewiesen“; aus der Satzliste des Kopf-Befunds genommen. |
| 4.2 „Gültigkeit“ gegen „berechtigt“ | Abschnitt heißt „An wie vielen Tagen jede Vignette berechtigt (§ 11 Abs 1)“; die Einleitung grenzt gegen die „Gültigkeitsdauer“ nach § 11 Abs 5 Satz 2 ab; Absatz unter `## Rechtsprechung` und Kopf-Befund entsprechend umformuliert. |
| 4.3 `Vignette.tage`, „mit Ablauf“ | Docstring: „mit Ablauf“ nur für Satz 3 und 4 der Zweimonatsvignette. |
| 4.4 Fragen ohne alle Annahmen | `frage_jahresvignette_schaltjahr`: „im Modell für Kalenderjahre ab 2001“ und erster Tag als ganzer Tag; `frage_zweimonatsvignette_mindestens_60_tage` und Kopf-Befund: Annahme „erster Gültigkeitstag gilt ganz, Wirksamkeit nach dem Kauf nicht modelliert“. |
| 4.5 Einleitung des Abschnitts pauschal | „Die meisten Sätze … ; die Sätze zur Jahresvignette ein Kalenderjahr ab 2001“; die Annahme zum ersten Tag steht dort auch. |
| 4.6 „jetzt“ | Gestrichen. |
| Hinweis `site/module.md` | Bei der Integration ergänzt. |

## Werkzeuge und Quellen

* **Gelesen:** `AGENTS.md` (Abschnitt 3), `.agents/skills/semantische-pruefung/SKILL.md`, der Diff beider Dateien
  vollständig, in `BStMG/Vignette.lean` zusätzlich Kopf, `Vignette`, `jahresvignette`, `Vignette.letzterTag`,
  `Vignette.gueltigAm`, `LesartAb`, `klebevignetteZulaessig`, die Sätze zu den Lesarten und `bruecke_zwei_preise`
  (Annahme `h`); in `Grundlagen/Datum.lean` `schaltjahr`, `tageImMonat`, `gueltig`, `le`, `tageVorJahr`,
  `tageVorMonat`, `toTag`, `plusMonate`, `tageVorJahr_succ`, `plusMonate_mono`, `monateUntergrenze`,
  `monateObergrenze`, `monate_laenge`; in `AVG/Fristen.lean` `Tag`, `tagNr`, `plusMonate`.
* **RIS:** einmal § 11 BStMG 2002 (`NOR40272738`, Fassung vom 12. Dezember 2026), keine Judikatur-Abfrage.
* **Lean:** eine Testdatei unter `paket/tmp-review/` (danach gelöscht) gegen das gebaute Modul: `gueltigAm_iff_tage`
  ohne `hd`/`h2000` bewiesen (Fund 4.1); `#eval` für die Endtage und Tageszahlen oben, die Gegenbeispiele zu `hk`, `hd`
  und `h2000` und die Jahresvignette mit erstem Tag 15. 3. 2027. Kein `lake build` des Projekts.

Keine Rechtsauskunft. Siehe README.
