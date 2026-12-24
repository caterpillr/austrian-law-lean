import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lesarten

/-!
# Kärntner Volksbegehrensgesetz 2023: Einleitungsantrag, Eintragungszeitraum und Kostenbeitrag (§§ 1, 3, 5, 7, 8 K-VbegG 2023)

Fassung: RIS, Landesrecht in der geltenden Fassung am 23. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Kärntner Volksbegehrensgesetz 2023 – K-VbegG 2023, LGBl. Nr. 12/2023, zuletzt geändert durch LGBl. Nr. 65/2026 (Gesetzesnummer
`20000574`). Dokumentnummern: § 1 `LKT40017741`, § 3 `LKT40017743`, § 4 `LKT40017744`, § 5 `LKT40017745`, § 7 `LKT40017747`,
§ 8 `LKT40017748`, § 15 `LKT40017755`. Das Gesetz ist in dieser Fassung seit 1. Juli 2025 in Kraft (§ 22 Abs 1, `LKT40018248`).

Zitate:
* **§ 1 Abs 1 K-VbegG 2023:** „Mindestens 7.500 zum Landtag wahlberechtigte Personen haben gemäß Art. 31 Abs. 2 K-LVG das Recht, ein
  Volksbegehren zu stellen; […]“
* **§ 3 Abs 6 K-VbegG 2023:** „Gleichzeitig mit der Anmeldung hat der Bevollmächtigte einen Kostenbeitrag von 500 Euro bei der
  Landeswahlbehörde in bar zu erlegen. Wird der Kostenbeitrag nicht erlegt, liegt keine Anmeldung vor.“
* **§ 3 Abs 7 K-VbegG 2023:** „Der Kostenbeitrag gemäß Abs. 5 ist zurückzuerstatten, wenn 1. die Landeswahlbehörde gemäß § 15 Abs. 2
  entscheidet, dass ein Volksbegehren vorliegt; 2. der Antrag gemäß § 5 Abs. 4 zurückgezogen wird.“
* **§ 3 Abs 8 K-VbegG 2023:** „Der Kostenbeitrag gemäß Abs. 5 verfällt, wenn 1. dem Antrag gemäß § 7 nicht stattgegeben wird oder 2. die
  Landeswahlbehörde gemäß § 15 Abs. 2 feststellt, dass ein Volksbegehren nicht vorliegt.“
* **§ 4 Abs 6 K-VbegG 2023 (Satz 1):** „Bis zur Einbringung des Einleitungsantrags kann die Anmeldung des Volksbegehrens zurückgezogen werden.“ (Über den Kostenbeitrag sagt diese Bestimmung nichts.)
* **§ 5 Abs 3 K-VbegG 2023:** „Für den Einleitungsantrag sind mindestens 2.000 Unterstützungserklärungen erforderlich.“
* **§ 7 Abs 2 K-VbegG 2023:** „Dem Antrag ist stattzugeben, wenn die Voraussetzungen für die Einleitung des Verfahrens für ein
  Volksbegehren (§ 5 Abs. 2) erfüllt sind und die erforderliche Zahl an Unterstützungserklärungen (§ 5 Abs. 3) laut Abfrage in der für
  das Volksbegehren gebildeten Datenverarbeitung abgegeben worden sind. Andernfalls ist der Antrag abzuweisen.“
* **§ 8 Abs 2 K-VbegG 2023:** „Der Eintragungszeitraum hat sich grundsätzlich auf acht aufeinanderfolgende Tage zu erstrecken und darf
  nicht an einem Samstag oder Sonntag beginnen oder enden. Liegen im Eintragungszeitraum gesetzliche Feiertage, so verlängert sich der
  Eintragungszeitraum entsprechend.“
* **§ 8 Abs 3 K-VbegG 2023:** „Zwischen dem Tag der Verlautbarung der Entscheidung (§ 7 Abs. 3) und dem ersten Tag des
  Eintragungszeitraumes muss eine Frist von mindestens neun Wochen liegen. Der Eintragungszeitraum ist so festzusetzen, dass er nicht
  später als sechs Monate nach dem Tag der Verlautbarung (§ 7 Abs. 3) endet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wochentage nach `Datum.wochentag` (0 Montag bis 6 Sonntag).

## Geltungsbeginn

Die Fassung dieses Moduls gilt seit dem 1. Juli 2025 (§ 22 Abs 1 K-VbegG 2023; RIS: ‚ab 2025-07-01‘ für alle hier zitierten Bestimmungen).
§ 20 (Datenschutz) gilt seit dem 20. Oktober 2026 in der jetzigen Fassung und ist hier nicht modelliert. Für Einleitungsanträge, die vor dem
1. Juli 2025 eingebracht wurden, gilt das Kärntner Volksbegehrensgesetz LGBl. Nr. 28/1975 in der Fassung LGBl. Nr. 29/2020 (§ 22 Abs 3;
Anlage 7, Art II Abs 2 und 3). Das Modell rechnet solche Fälle nicht: `eintragungszeitraumAm` gibt für sie `none` aus. `kostenbeitrag` hat keinen Stichtag: Es gibt nur an, was das heutige Gesetz sagt, und gilt
nicht für Volksbegehren nach dem Gesetz von 1975. Zur Anlage 7: Mit ‚dieses Gesetz‘ meint Art II Abs 3 das Änderungsgesetz LGBl. Nr. 60/2023
(kundgemacht am 17. Juli 2023), nicht das K-VbegG 2023.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS beim Verwaltungsgerichtshof, beim Verfassungsgerichtshof und bei den Landesverwaltungsgerichten, je
Rechtssätze und Entscheidungstexte getrennt. Suchworte ‚Volksbegehren‘ UND ‚Kärnten‘: Verwaltungsgerichtshof 0 und 1, Verfassungsgerichtshof 1 und 14,
Landesverwaltungsgerichte 3 und 3 Treffer. Suchworte ‚Volksbegehrensgesetz‘ UND ‚Kärnten‘ und ‚K-VbegG‘: nur je eine Entscheidung der
Landesverwaltungsgerichte, gelesen: LVwG Kärnten KLVwG-337/6/2022 vom 9. Mai 2022 (eine Versammlung während der Pandemie; das Gesetz von 2023 gab es noch
nicht). Die übrigen Treffer sind nicht gelesen. Die Landesverfassung (Art 31 K-LVG, Quorum 7.500) steht in `Landesverfassung.Volksrechte`.

## Befunde

* **Kostenbeitrag: Rückerstattung und Verfall gehen auseinander, und zum Rückzug der Anmeldung steht nichts da (`kostenbeitrag`,
  `anmeldung_zurueck_ungeregelt`).** Wird die Anmeldung vor dem Einleitungsantrag zurückgezogen, sagt das Gesetz nichts zum
  Kostenbeitrag (§ 4 Abs 6). Das Modell gibt dort `nichtGeregelt` aus, nicht ‚verfallen‘ und nicht ‚zurückerstattet‘. Auch die
  Nichtzulassung (§ 4 Abs 2 und 3) und der Fristablauf ohne Einleitungsantrag (§ 4 Abs 7) sind nicht als Anlass geführt.
* **Der Verweis auf ‚Abs. 5‘ in § 3 Abs 7 und 8 zeigt auf den falschen Absatz.** Der Kostenbeitrag steht in § 3 Abs 6; Abs 5 sagt, wer Bevollmächtigter
  sein kann. Das Modell liest den Verweis als Verweis auf den Kostenbeitrag. Mutmaßlich ein Redaktionsversehen, das schon im Entwurf steht.
* **Ohne Kostenbeitrag keine Anmeldung (`anmeldungScheitertAmBeitrag`).** Erlegt der Bevollmächtigte die 500 Euro nicht in bar, liegt keine Anmeldung
  vor (§ 3 Abs 6 Satz 2). Ob auch sonst alles stimmt, prüft das Modell nicht.
* **Mindestzahl und Eintragungszeitraum (`einleitungsAntragGenug`, `ktn_vbeg_abstand_grenze`).** 1 999 Unterstützungserklärungen reichen nicht, 2 000 reichen
  (§ 5 Abs 3). Der früheste erste Tag des Eintragungszeitraums ist der 64. Tag nach der Verlautbarung.
* **Feiertage verlängern den Zeitraum (`eintragungszeitraumZulaessig`).** Die Zahl der Feiertage kommt aus dem Kalender; der Zeitraum wird so lange
  verlängert, bis die Feiertage darin mitgezählt sind. Ob auch ein Feiertag am Wochenende verlängert, ist offen. Wo beide Zählungen verschieden
  ausgehen, ist das Ergebnis `offen` (`ktn_feiertag_am_wochenende`).

**Annahmen (Lesarten):**
(1) „Zwischen“ dem Tag der Verlautbarung und dem ersten Tag liegen mindestens neun Wochen: Keiner der beiden Tage zählt zur Frist. Die neun Wochen nach
der Verlautbarung enden nach § 32 Abs 2 AVG mit Ablauf des 63. Tages; der erste Tag ist daher frühestens der 64. Tag nach der Verlautbarung.
(2) ‚Sechs Monate nach dem Tag der Verlautbarung‘ wird mit der Klemmregel gerechnet (`Datum.plusMonate`, § 32 Abs 2 AVG): fehlt der Tag im Zielmonat,
gilt der letzte Tag dieses Monats.
(3) ‚entsprechend‘ verlängert: jeder gesetzliche Feiertag im Zeitraum (§ 7 Abs 2 ARG, `ARG.Feiertage.istFeiertag`) verlängert um einen Tag, auch einer,
der erst durch die Verlängerung in den Zeitraum fällt. Ob ein Feiertag am Samstag oder Sonntag mitzählt, lässt das Modell offen.
(3a) Gegenlesarten: statt unzulässig zu sein, könnte sich ein Zeitraum, der am Wochenende enden würde, bis Montag verlängern; § 8 Abs 2 spricht nur
‚grundsätzlich‘ von acht Tagen.
(4) Die Ende-Regel gilt für den Tag, an dem der Zeitraum tatsächlich endet.

## Nicht modelliert

* `eintragungszeitraumAm` setzt voraus, dass die Anmeldung nicht vor der Kundmachung dieses Gesetzes schriftlich angemeldet wurde (Anlage 7,
  Art II Abs 3: dann gilt das Gesetz von 1975); geprüft wird nur der Tag des Einleitungsantrags.
* Die abweichende Entscheidung des Verfassungsgerichtshofs nach § 17 und ihre Folgen für den Kostenbeitrag.
* Die Überschreitung der Abstandsgrenze bei Katastrophe oder Notstand (§ 8 Abs 5) und die Neufestsetzung des Zeitraums.
* Die Zulassungsvoraussetzungen der Anmeldung (§ 3 Abs 2, 3 und 5; § 4 Abs 2 und 3): sie sind im Modell keine Eingabe; die Zählung nach § 6 Abs 5 (eine Unterstützungserklärung je Person) und die Unterstützungserklärungen aus der Zeit vor 2025 (§ 22 Abs 4) ebenso.
* Die Entscheidungsfristen des § 4 Abs 1 (zwei Wochen) und des § 7 Abs 1 (ein Monat): das Gesetz sagt nicht, wie sie zu rechnen sind
  (kein eigener Fristlauf wie in § 20 Salzburg). Ohne Rahmen gibt es kein Fristende.
* Das Quorum des Art 31 Abs 2 K-LVG und die Entscheidung der Landeswahlbehörde nach § 15 Abs 2 (`Landesverfassung.Volksrechte`).
* Die Eintragung selbst (§§ 10 bis 13: Eintragungsrecht, Orte, Online-Verfahren) und die Ermittlung des Ergebnisses (§§ 14 bis 17).
* Die Löschungsfristen des § 4 Abs 7 und § 6 Abs 3 (31. Dezember des Jahres, das auf das Jahr der Anmeldung folgt) und die Übergangsbestimmungen des § 22
  Abs 4 sowie Anlage 7 (Art II LGBl. Nr. 60/2023) zu Anträgen vor dem 1. Juli 2025 (als Geltungsgrenze genutzt wird nur § 22 Abs 3).
* Die Anlagen (Muster) und die Kosten nach § 19.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 5, 7, 8, 15, 22 K-VbegG 2023 | `ktn_einleitung_grenze`, `ktn_volksbegehren_grenze`, `ktn_vbeg_abstand_grenze`, `randtag_samstag`, `ktn_sechs_monate_grenze`, `ktn_geltung_grenze`

namespace AustrianLawLean.KtnVbegG.Volksbegehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 1 Abs 1 Satz 1: Wahlberechtigte, die das Recht haben, ein Volksbegehren zu stellen. -/
def mindestWahlberechtigte : Nat := 7500

/-- § 1 Abs 1: Hat eine Anzahl wahlberechtigter Personen das Recht, ein Volksbegehren zu stellen? -/
def volksbegehrenRecht (wahlberechtigte : Nat) : Bool :=
  decide (mindestWahlberechtigte ≤ wahlberechtigte)

/-- § 5 Abs 3: Mindestzahl der Unterstützungserklärungen für den Einleitungsantrag. -/
def einleitungsMinimum : Nat := 2000

/-- § 5 Abs 3 und § 7 Abs 2: Hat der Einleitungsantrag die erforderliche Zahl an Unterstützungserklärungen? -/
def einleitungsAntragGenug (unterstuetzungen : Nat) : Bool :=
  decide (einleitungsMinimum ≤ unterstuetzungen)

/-- § 3 Abs 6: Kostenbeitrag von 500 Euro, in ganzen Cent. -/
def kostenbeitragCent : Nat := 50000

/-- § 3 Abs 6 Satz 2: Wird der Kostenbeitrag nicht (in bar) erlegt, liegt keine Anmeldung vor. -/
def anmeldungScheitertAmBeitrag (barErlegtCent : Nat) : Bool :=
  decide (barErlegtCent < kostenbeitragCent)

/-- Anlass, der den Kostenbeitrag der Anmeldung betrifft. -/
inductive Anlass where
  /-- § 3 Abs 7 Z 1 in Verbindung mit § 15 Abs 2: die Landeswahlbehörde stellt ein Volksbegehren fest. -/
  | volksbegehrenFestgestellt
  /-- § 3 Abs 7 Z 2 in Verbindung mit § 5 Abs 4: der Einleitungsantrag wird zurückgezogen. -/
  | einleitungsantragZurueckgezogen
  /-- § 3 Abs 8 Z 1 in Verbindung mit § 7: dem Einleitungsantrag wird nicht stattgegeben. -/
  | einleitungsantragAbgewiesen
  /-- § 3 Abs 8 Z 2 in Verbindung mit § 15 Abs 2: die Landeswahlbehörde stellt kein Volksbegehren fest. -/
  | keinVolksbegehren
  /-- § 4 Abs 6: die Anmeldung wird vor dem Einleitungsantrag zurückgezogen (zum Kostenbeitrag steht nichts im Gesetz). -/
  | anmeldungZurueckgezogen
  deriving DecidableEq, Repr

/-- Was mit dem Kostenbeitrag geschieht. `nichtGeregelt` heißt: der Wortlaut sagt dazu nichts. -/
inductive Kostenausgang where
  | zurueckerstattet
  | verfallen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 3 Abs 7 und 8: Rückerstattung oder Verfall des Kostenbeitrags je Anlass. -/
def kostenbeitrag : Anlass → Kostenausgang
  | .volksbegehrenFestgestellt => .zurueckerstattet
  | .einleitungsantragZurueckgezogen => .zurueckerstattet
  | .einleitungsantragAbgewiesen => .verfallen
  | .keinVolksbegehren => .verfallen
  | .anmeldungZurueckgezogen => .nichtGeregelt

/-- Wochenende? Samstag ist 5, Sonntag ist 6 (`Datum.wochentag`). -/
def istWerktag (d : Datum) : Bool :=
  decide (Datum.wochentag d < 5)

/-- § 8 Abs 2 Satz 1: die Grundlänge des Eintragungszeitraums sind acht aufeinanderfolgende Tage. -/
def grundlaenge : Nat := 8

/-- Die gesetzlichen Feiertage (§ 7 Abs 2 ARG) unter den `tage` Tagen ab `beginn`; mit `nurWerktage` nur die auf Montag bis Freitag. -/
def feiertageIm (beginn : Datum) (tage : Nat) (nurWerktage : Bool) : Nat :=
  ((List.range tage).filter fun i =>
    ARG.Feiertage.istFeiertag (Datum.plusTage beginn i) && (!nurWerktage || istWerktag (Datum.plusTage beginn i))).length

/-- § 8 Abs 2 Satz 2 (Lesart): acht Tage, verlängert um jeden Feiertag im Zeitraum, auch um die, die erst durch die Verlängerung hineinfallen
    (vier Schritte reichen: mehr als vier Feiertage liegen nie in zwölf Tagen). `nurWerktage`: die Lesart, dass ein Feiertag am Wochenende nicht verlängert. -/
def laengeEintragungszeitraum (beginn : Datum) (nurWerktage : Bool) : Nat :=
  let schritt := fun l => grundlaenge + feiertageIm beginn l nurWerktage
  schritt (schritt (schritt (schritt grundlaenge)))

/-- Letzter Tag des Eintragungszeitraums (Lesart: der erste Tag zählt mit). -/
def eintragungsEnde (beginn : Datum) (nurWerktage : Bool) : Datum :=
  Datum.plusTage beginn (laengeEintragungszeitraum beginn nurWerktage - 1)

/-- § 8 Abs 2 Satz 1: weder der erste noch der letzte Tag fällt auf einen Samstag oder Sonntag. -/
def randtagenZulaessig (beginn : Datum) (nurWerktage : Bool) : Bool :=
  istWerktag beginn && istWerktag (eintragungsEnde beginn nurWerktage)

/-- § 8 Abs 3 Satz 1 (Lesart: zwischen beiden Tagen liegen neun Wochen, also 63 Tage; der früheste erste Tag ist der 64. Tag):
    der erste Tag liegt mindestens 64 Tage nach der Verlautbarung. -/
def abstandZulaessig (verlautbarung beginn : Datum) : Bool :=
  Datum.le (Datum.plusTage verlautbarung 64) beginn

/-- § 8 Abs 3 Satz 2 (Lesart: Klemmregel): der Zeitraum endet spätestens sechs Monate nach der Verlautbarung. -/
def endeInSechsMonaten (verlautbarung beginn : Datum) (nurWerktage : Bool) : Bool :=
  Datum.le (eintragungsEnde beginn nurWerktage) (Datum.plusMonate verlautbarung 6)

/-- § 8 Abs 2 und 3 nach einer der beiden Zählungen der Feiertage. -/
def zulaessigNachZaehlung (verlautbarung beginn : Datum) (nurWerktage : Bool) : Bool :=
  randtagenZulaessig beginn nurWerktage && abstandZulaessig verlautbarung beginn
    && endeInSechsMonaten verlautbarung beginn nurWerktage

/-- § 8 Abs 2 und 3: ist der Eintragungszeitraum zulässig? `offen`, wenn es davon abhängt, ob ein Feiertag am Wochenende verlängert. -/
def eintragungszeitraumZulaessig (verlautbarung beginn : Datum) : Wertung :=
  Lesarten.zusammen (Wertung.ofBool (zulaessigNachZaehlung verlautbarung beginn false))
    (Wertung.ofBool (zulaessigNachZaehlung verlautbarung beginn true))

/-- Geltungsbeginn der hier modellierten Fassung (§ 22 Abs 1 K-VbegG 2023). -/
def geltungsbeginn : Datum := ⟨2025, 7, 1⟩

/-- § 8 Abs 2 und 3 am Tag der Einbringung des Einleitungsantrags: `none`, wenn der Antrag vor dem Geltungsbeginn eingebracht wurde
    (dann gilt das Gesetz von 1975, § 22 Abs 3). Vorausgesetzt ist, dass die Anmeldung nicht vor der Kundmachung dieses Gesetzes
    eingebracht wurde (Anlage 7, Art II Abs 3; nicht geprüft). -/
def eintragungszeitraumAm (einbringung verlautbarung beginn : Datum) : Option Wertung :=
  if Datum.le geltungsbeginn einbringung then some (eintragungszeitraumZulaessig verlautbarung beginn) else none

/-! ## Sätze -/

/-- Geltungsbeginn (Grenze): ein Einleitungsantrag am 30. Juni 2025 fällt noch unter das alte Gesetz (`none`); am 1. Juli 2025 gilt die
    Fassung. Verlautbarung 1. August 2025 (Freitag), Beginn 6. Oktober 2025 (Montag, 66 Tage später) ist zulässig. -/
theorem ktn_geltung_grenze :
    eintragungszeitraumAm ⟨2025, 6, 30⟩ ⟨2025, 8, 1⟩ ⟨2025, 10, 6⟩ = none ∧
    eintragungszeitraumAm ⟨2025, 7, 1⟩ ⟨2025, 8, 1⟩ ⟨2025, 10, 6⟩ = some .ja := by
  decide +kernel

/-- § 5 Abs 3: 1 999 Unterstützungserklärungen reichen nicht, 2 000 reichen. -/
theorem ktn_einleitung_grenze :
    einleitungsAntragGenug 1999 = false ∧ einleitungsAntragGenug 2000 = true := by
  decide

/-- § 1 Abs 1: 7 499 Wahlberechtigte reichen nicht, 7 500 reichen. -/
theorem ktn_volksbegehren_grenze :
    volksbegehrenRecht 7499 = false ∧ volksbegehrenRecht 7500 = true := by
  decide

/-- Befund: Die Zahlung ist in § 3 Abs 7 und 8 für die dort genannten Anlässe geregelt. Der Rückzug der Anmeldung vor dem
    Einleitungsantrag (§ 4 Abs 6) ist hier als ungeregelt modelliert; die Nicht-Zulassung (§ 4 Abs 2 und 3) und der Fristablauf ohne
    Einleitungsantrag (§ 4 Abs 7) sind im Modell nicht als Anlass geführt. Ausgewiesen: der Satz folgt aus der Definition. -/
theorem anmeldung_zurueck_ungeregelt :
    kostenbeitrag .anmeldungZurueckgezogen = .nichtGeregelt := by
  decide

/-- Nicht-Leerheit: jeder Ausgang des Kostenbeitrags wird erreicht. -/
example : kostenbeitrag .volksbegehrenFestgestellt = .zurueckerstattet ∧
    kostenbeitrag .keinVolksbegehren = .verfallen := by
  decide

/-- § 3 Abs 7 und 8: je Anlass, in der Reihenfolge des Gesetzes, zurückerstattet, zurückerstattet, verfallen, verfallen. -/
theorem ktn_kostenbeitrag_anlaesse :
    kostenbeitrag .volksbegehrenFestgestellt = .zurueckerstattet ∧ kostenbeitrag .einleitungsantragZurueckgezogen = .zurueckerstattet ∧
    kostenbeitrag .einleitungsantragAbgewiesen = .verfallen ∧ kostenbeitrag .keinVolksbegehren = .verfallen := by
  decide

/-- § 3 Abs 6: 500 Euro sind 50 000 Cent. -/
theorem kostenbeitrag_betrag : kostenbeitragCent = 500 * 100 := by
  decide

/-- Wochentage: der 1. März 2027 ist ein Montag (0). -/
theorem ktn_wochentag_beispiel : Datum.wochentag ⟨2027, 3, 1⟩ = 0 := by
  decide

/-- § 3 Abs 6 Satz 2 (Grenze): 499,99 Euro reichen nicht, 500 Euro schon. -/
theorem ktn_beitrag_grenze :
    anmeldungScheitertAmBeitrag 49999 = true ∧ anmeldungScheitertAmBeitrag 50000 = false := by
  decide

/-- § 8 Abs 3 Satz 1 (Grenze): Verlautbarung am 5. Januar 2027 (Dienstag). Am 9. März 2027 (63 Tage später) reicht der Abstand nicht,
    am 10. März 2027 (64 Tage später, Mittwoch) schon. -/
theorem ktn_vbeg_abstand_grenze :
    abstandZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 9⟩ = false ∧
    abstandZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 10⟩ = true := by
  decide

/-- Ein Zeitraum ab Mittwoch, 10. März 2027, ohne Feiertag, hat acht Tage, endet am 17. März 2027 und ist zulässig. -/
example : laengeEintragungszeitraum ⟨2027, 3, 10⟩ false = 8 ∧
    eintragungszeitraumZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 10⟩ = .ja := by
  decide +kernel

/-- § 8 Abs 2 Satz 1 (Randtag): Ein Zeitraum ab Freitag, 22. Oktober 2027, enthält den Feiertag 26. Oktober, hat neun Tage und endet
    am Samstag, 30. Oktober 2027: unzulässig. Ab Freitag, 15. Oktober, ohne Feiertag, endet er nach acht Tagen am Freitag und ist zulässig. -/
theorem randtag_samstag :
    laengeEintragungszeitraum ⟨2027, 10, 22⟩ false = 9 ∧
    eintragungszeitraumZulaessig ⟨2027, 8, 2⟩ ⟨2027, 10, 22⟩ = .nein ∧
    eintragungszeitraumZulaessig ⟨2027, 8, 2⟩ ⟨2027, 10, 15⟩ = .ja := by
  decide +kernel

/-- Zählen Feiertage am Wochenende mit (25. und 26. Dezember 2027), reicht der Zeitraum ab Donnerstag, 23. Dezember, bis Sonntag, 2. Jänner 2028
    (elf Tage, unzulässig); sonst endet er am Donnerstag, 30. Dezember. Das Ergebnis ist offen. -/
theorem ktn_feiertag_am_wochenende :
    laengeEintragungszeitraum ⟨2027, 12, 23⟩ false = 11 ∧ laengeEintragungszeitraum ⟨2027, 12, 23⟩ true = 8 ∧
    eintragungszeitraumZulaessig ⟨2027, 9, 1⟩ ⟨2027, 12, 23⟩ = .offen := by
  decide +kernel

/-- Dieselben Feiertage am Wochenende nach beiden Zählungen: letzter Tag, Randtage und die sechs Monate (Verlautbarung 1. Juli 2027) gehen
    auseinander. -/
theorem ktn_zaehlungen_verschieden :
    eintragungsEnde ⟨2027, 12, 23⟩ false = ⟨2028, 1, 2⟩ ∧ eintragungsEnde ⟨2027, 12, 23⟩ true = ⟨2027, 12, 30⟩ ∧
    randtagenZulaessig ⟨2027, 12, 23⟩ false = false ∧ randtagenZulaessig ⟨2027, 12, 23⟩ true = true ∧
    endeInSechsMonaten ⟨2027, 7, 1⟩ ⟨2027, 12, 23⟩ false = false ∧ endeInSechsMonaten ⟨2027, 7, 1⟩ ⟨2027, 12, 23⟩ true = true ∧
    zulaessigNachZaehlung ⟨2027, 9, 1⟩ ⟨2027, 12, 23⟩ false = false ∧ zulaessigNachZaehlung ⟨2027, 7, 1⟩ ⟨2027, 12, 23⟩ true = true := by
  decide +kernel

/-- § 8 Abs 3 Satz 2 (Grenze, Lesart Klemmregel): Verlautbarung am 5. Januar 2027; ein achttägiger Zeitraum, der am 28. Juni 2027 beginnt,
    endet am 5. Juli 2027 und ist noch zulässig; ab 29. Juni 2027 endet er nach den sechs Monaten. -/
theorem ktn_sechs_monate_grenze :
    endeInSechsMonaten ⟨2027, 1, 5⟩ ⟨2027, 6, 28⟩ false = true ∧ endeInSechsMonaten ⟨2027, 1, 5⟩ ⟨2027, 6, 29⟩ false = false := by
  decide +kernel

/-- § 8 Abs 2 Satz 1 (Beginn): Ein Zeitraum, der am Samstag, 13. März 2027, beginnt, ist unzulässig. -/
example : eintragungszeitraumZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 13⟩ = .nein := by
  decide +kernel

end AustrianLawLean.KtnVbegG.Volksbegehren
