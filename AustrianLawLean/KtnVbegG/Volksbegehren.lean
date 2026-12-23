import AustrianLawLean.Grundlagen.Datum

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
Anlage 7, Art II Abs 2 und 3). Das Modell rechnet solche Fälle nicht: `eintragungszeitraumAm` gibt für sie `none` aus, und der Kostenbeitrag
(`kostenbeitrag`) ist nur für Anmeldungen modelliert, die nach dem Geltungsbeginn liegen.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: VfGH- und Justiz-Rechtssätze und LVwG-Entscheidungstexte zum Gesetzesnamen (keine Treffer), VfGH-Entscheidungstexte
zum Wort ‚Volksbegehren‘ (ein Treffer zum Vorarlberger Gesetz, nicht zitiert). Die Bestimmungen sind aus dem Gesetzeswortlaut modelliert; die Landesverfassung (Art 31 K-LVG, Quorum 7.500)
steht in `Landesverfassung.Volksrechte`.

## Befunde

* **Kostenbeitrag: Rückerstattung und Verfall gehen auseinander, und zum Rückzug der Anmeldung steht nichts da (`kostenbeitrag`,
  `anmeldung_zurueck_ungeregelt`).** Wird die Anmeldung vor dem Einleitungsantrag zurückgezogen, sagt das Gesetz nichts zum
  Kostenbeitrag (§ 4 Abs 6). Das Modell gibt dort `nichtGeregelt` aus, nicht ‚verfallen‘ und nicht ‚zurückerstattet‘. Auch die
  Nichtzulassung (§ 4 Abs 2 und 3) und der Fristablauf ohne Einleitungsantrag (§ 4 Abs 7) sind nicht als Anlass geführt.
* **Verweis auf ‚Abs. 5‘ in § 3 Abs 7 und 8 zeigt auf den falschen Absatz.** Der Kostenbeitrag steht nach dem Wortlaut in § 3 Abs 6; Abs 5 betrifft
  die Bevollmächtigten und ihre Stellvertreter. Das Modell liest „Abs. 5“ als Verweis auf den Kostenbeitrag (Abs 6). Das ist eine
  Lesart, kein gesicherter Fehler des Textes; ob der Gesetzgeber einen Fehler gemacht hat, bleibt offen.
* **Mindestzahl und Eintragungszeitraum (`einleitungsAntragGenug`, `eintragungszeitraum_grenzen`).** 1 999 Unterstützungserklärungen
  reichen nicht, 2 000 reichen (§ 5 Abs 3). Der Abstand zur Verlautbarung ist auf den Tag genau geprüft (Lesart: der 64. Tag nach der Verlautbarung ist der früheste erste Tag).
* **Wochenende am Rand des Zeitraums (`randtag_samstag`).** Ein Zeitraum, der durch einen Feiertag auf neun Tage verlängert wird,
  kann an einem Samstag enden; die Regel gilt dann für das Ende, nicht nur für den Beginn.

**Annahmen (Lesarten):**
(1) „Zwischen“ der Verlautbarung und dem ersten Tag liegen mindestens neun Wochen (63 Tage): der erste Tag ist frühestens der 64. Tag
nach der Verlautbarung (`Datum.plusTage` mit 64), so dass zwischen beiden genau 63 Tage liegen. Liest man ‚Frist von neun Wochen‘ als
Abstand von 63 Tagen, wäre der 63. Tag zulässig; der Wortlaut entscheidet das nicht sicher. Das Modell folgt dem Wortlaut („zwischen“).
(2) ‚Sechs Monate nach dem Tag der Verlautbarung‘ wird mit der Klemmregel gerechnet (`Datum.plusMonate`): fehlt der Tag im Zielmonat,
gilt der letzte Tag dieses Monats. Das Gesetz enthält dazu keine eigene Regel.
(3) ‚entsprechend‘ verlängert: jeder Feiertag im Zeitraum verlängert um einen Tag. Die Zahl der Feiertage ist eine Eingabe; das
Modell prüft nicht, ob sie zur gewählten Länge passt (die Länge hängt von der Zahl ab, die Zahl von der Länge).
(3a) Gegenlesarten: ein Feiertag, der auf ein Wochenende fällt, verlängert vielleicht nicht; statt unzulässig zu sein könnte sich ein
Zeitraum, der am Wochenende enden würde, bis Montag verlängern; § 8 Abs 2 spricht nur ‚grundsätzlich‘ von acht Tagen.
(4) Die Ende-Regel gilt für den Tag, an dem der Zeitraum tatsächlich endet (der letzte Tag ist der Tag, der `laenge − 1` Tage nach
dem ersten liegt).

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

-- Modultabelle: §§ 1, 3, 4, 5, 7, 8, 15, 22 K-VbegG 2023 | `einleitung_grenze`, `volksbegehren_grenze`, `eintragungszeitraum_grenzen`, `randtag_samstag`, `sechs_monate_grenze`, `geltung_grenze`

namespace AustrianLawLean.KtnVbegG.Volksbegehren

open AustrianLawLean.Grundlagen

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

/-- § 8 Abs 2 Satz 2 (Lesart): jeder gesetzliche Feiertag im Zeitraum verlängert ihn um einen Tag.
    Die Zahl der Feiertage ist eine Eingabe. -/
def laengeEintragungszeitraum (feiertage : Nat) : Nat :=
  grundlaenge + feiertage

/-- Letzter Tag des Eintragungszeitraums (Lesart: der erste Tag zählt mit). -/
def eintragungsEnde (beginn : Datum) (feiertage : Nat) : Datum :=
  Datum.plusTage beginn (laengeEintragungszeitraum feiertage - 1)

/-- § 8 Abs 2 Satz 1: weder der erste noch der letzte Tag fällt auf einen Samstag oder Sonntag. -/
def randtagenZulaessig (beginn : Datum) (feiertage : Nat) : Bool :=
  istWerktag beginn && istWerktag (eintragungsEnde beginn feiertage)

/-- § 8 Abs 3 Satz 1 (Lesart: zwischen beiden Tagen liegen neun Wochen, also 63 Tage; der früheste erste Tag ist der 64. Tag):
    der erste Tag liegt mindestens 64 Tage nach der Verlautbarung. -/
def abstandZulaessig (verlautbarung beginn : Datum) : Bool :=
  Datum.le (Datum.plusTage verlautbarung 64) beginn

/-- § 8 Abs 3 Satz 2 (Lesart: Klemmregel): der Zeitraum endet spätestens sechs Monate nach der Verlautbarung. -/
def endeInSechsMonaten (verlautbarung beginn : Datum) (feiertage : Nat) : Bool :=
  Datum.le (eintragungsEnde beginn feiertage) (Datum.plusMonate verlautbarung 6)

/-- § 8 Abs 2 und 3 zusammen: ist der Eintragungszeitraum nach dem Gesetz zulässig? -/
def eintragungszeitraumZulaessig (verlautbarung beginn : Datum) (feiertage : Nat) : Bool :=
  randtagenZulaessig beginn feiertage && abstandZulaessig verlautbarung beginn
    && endeInSechsMonaten verlautbarung beginn feiertage

/-- Geltungsbeginn der hier modellierten Fassung (§ 22 Abs 1 K-VbegG 2023). -/
def geltungsbeginn : Datum := ⟨2025, 7, 1⟩

/-- § 8 Abs 2 und 3 am Tag der Einbringung des Einleitungsantrags: `none`, wenn der Antrag vor dem Geltungsbeginn eingebracht wurde
    (dann gilt das Gesetz von 1975, § 22 Abs 3). Vorausgesetzt ist, dass die Anmeldung nicht vor der Kundmachung dieses Gesetzes
    eingebracht wurde (Anlage 7, Art II Abs 3; nicht geprüft). -/
def eintragungszeitraumAm (einbringung verlautbarung beginn : Datum) (feiertage : Nat) : Option Bool :=
  if Datum.le geltungsbeginn einbringung then some (eintragungszeitraumZulaessig verlautbarung beginn feiertage) else none

/-! ## Sätze -/

/-- Geltungsbeginn (Grenze): ein Einleitungsantrag am 30. Juni 2025 fällt noch unter das alte Gesetz (`none`); am 1. Juli 2025 gilt die
    Fassung. Verlautbarung 1. August 2025 (Freitag), Beginn 6. Oktober 2025 (Montag, 66 Tage später) ist zulässig. -/
theorem geltung_grenze :
    eintragungszeitraumAm ⟨2025, 6, 30⟩ ⟨2025, 8, 1⟩ ⟨2025, 10, 6⟩ 0 = none ∧
    eintragungszeitraumAm ⟨2025, 7, 1⟩ ⟨2025, 8, 1⟩ ⟨2025, 10, 6⟩ 0 = some true := by
  decide +kernel

/-- § 5 Abs 3: 1 999 Unterstützungserklärungen reichen nicht, 2 000 reichen. -/
theorem einleitung_grenze :
    einleitungsAntragGenug 1999 = false ∧ einleitungsAntragGenug 2000 = true := by
  decide

/-- § 1 Abs 1: 7 499 Wahlberechtigte reichen nicht, 7 500 reichen. -/
theorem volksbegehren_grenze :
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

/-- § 3 Abs 6: 500 Euro sind 50 000 Cent. -/
theorem kostenbeitrag_betrag : kostenbeitragCent = 500 * 100 := by
  decide

/-- Wochentage: der 1. März 2027 ist ein Montag (0). -/
theorem wochentag_beispiel : Datum.wochentag ⟨2027, 3, 1⟩ = 0 := by
  decide

/-- § 8 Abs 3 Satz 1 (Grenze): Verlautbarung am 5. Januar 2027 (Dienstag). Am 9. März 2027 (63 Tage später) reicht der Abstand nicht,
    am 10. März 2027 (64 Tage später, Mittwoch) schon. Nach der Gegenlesart (Abstand von 63 Tagen, Annahme 1) wäre schon der 9. März zulässig. -/
theorem eintragungszeitraum_grenzen :
    abstandZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 9⟩ = false ∧
    abstandZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 10⟩ = true := by
  decide

/-- Ein achttägiger Zeitraum ab Mittwoch, 10. März 2027, ohne Feiertag, endet am 17. März 2027 und ist zulässig. -/
example : eintragungszeitraumZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 10⟩ 0 = true := by
  decide

/-- § 8 Abs 2 Satz 1 (Randtag): Ein Zeitraum ab Freitag, 22. Oktober 2027, mit einem Feiertag (26. Oktober, neun Tage) endet
    am Samstag, 30. Oktober 2027, und ist unzulässig. Ohne Feiertag (acht Tage) endete er am Freitag, 29. Oktober. -/
theorem randtag_samstag :
    eintragungszeitraumZulaessig ⟨2027, 8, 2⟩ ⟨2027, 10, 22⟩ 1 = false ∧
    eintragungszeitraumZulaessig ⟨2027, 8, 2⟩ ⟨2027, 10, 22⟩ 0 = true := by
  decide

/-- § 8 Abs 3 Satz 2 (Grenze, Lesart Klemmregel): Verlautbarung am 5. Januar 2027; ein achttägiger Zeitraum, der am 28. Juni 2027 beginnt,
    endet am 5. Juli 2027 und ist noch zulässig; ab 29. Juni 2027 endet er nach den sechs Monaten. -/
theorem sechs_monate_grenze :
    endeInSechsMonaten ⟨2027, 1, 5⟩ ⟨2027, 6, 28⟩ 0 = true ∧ endeInSechsMonaten ⟨2027, 1, 5⟩ ⟨2027, 6, 29⟩ 0 = false := by
  decide +kernel

/-- § 8 Abs 2 Satz 1 (Beginn): Ein Zeitraum, der am Samstag, 13. März 2027, beginnt, ist unzulässig. -/
example : eintragungszeitraumZulaessig ⟨2027, 1, 5⟩ ⟨2027, 3, 13⟩ 0 = false := by
  decide

end AustrianLawLean.KtnVbegG.Volksbegehren
