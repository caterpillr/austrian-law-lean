import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.KtnVbegG.Volksbegehren

/-!
# Kärntner Volksbegehren: Anmeldung, Zulassung, Unterstützungserklärung und Einleitungsantrag (§§ 3 bis 7 K-VbegG 2023)

Fassung: RIS, Landesrecht in der geltenden Fassung am 25. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Gesetzesnummer `20000574`. Dokumentnummern: § 3 `LKT40017743`, § 4 `LKT40017744`, § 5 `LKT40017745`, § 6 `LKT40017746`, § 7 `LKT40017747`,
§ 22 `LKT40018248`.

Zitate:
* **§ 3 Abs 2 Z 2 K-VbegG 2023:** „eine Kurzbezeichnung, die höchstens drei Worte umfassen darf“
* **§ 4 Abs 2 K-VbegG 2023:** „Die Anmeldung ist zuzulassen, wenn die Voraussetzungen gemäß § 3 Abs. 2 und 3 erfüllt sind.“
* **§ 4 Abs 7 K-VbegG 2023 (Satz 1):** „Wird der Einleitungsantrag nicht bis zum Ablauf des 31. Dezember des dem Jahr, in dem die Anmeldung
  vorgenommen wurde, folgenden Jahres gestellt, ist die Registrierung des Volksbegehrens zu löschen.“
* **§ 5 Abs 4 K-VbegG 2023:** „Bis zur Entscheidung über den Antrag kann ihn der Bevollmächtigte zurückziehen.“
* **§ 6 Abs 5 K-VbegG 2023 (Satz 1):** „Für jedes Volksbegehren darf ein Unterstützungswilliger nur eine Unterstützungserklärung abgeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2025 (§ 22 Abs 1). Anträge auf Einleitung, die davor eingebracht wurden, richten sich nach dem Gesetz von 1975
(§ 22 Abs 3). `stattgeben` gibt davor `none`, `loeschung` für Anmeldungen davor `offen`; die übrigen Funktionen haben kein Datum und geben das
heutige Recht wieder. `loeschung` gibt bei unmöglichen Angaben `none` (etwa ein Einleitungsantrag vor der Anmeldung).

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS beim Verfassungsgerichtshof, beim Verwaltungsgerichtshof und bei den Landesverwaltungsgerichten
(Rechtssätze) mit ‚Volksbegehren‘ UND ‚Unterstützungserklärung‘ sowie ‚Volksbegehren‘ UND ‚Verbesserung‘: keine Entscheidung zu diesem Gesetz.
VfGH E714/2025 (10. März 2026, ECLI:AT:VFGH:2026:E714.2025) zum VolksbegehrenG 2018 des Bundes sagt zum Bundesverfahren, dass das AVG
(Art I Abs 3 Z 4 EGVG) und damit § 13 Abs 3 AVG nicht gilt; das ist nicht auf das Landesverfahren übertragen.

## Befunde

* **Die Kurzbezeichnung darf drei Worte haben, nicht vier (`kurzbezeichnung_grenze`).**
* **Die Löschfrist endet am 31. Dezember des Folgejahres (`loeschung_grenze`):** Wer im Jänner oder im Dezember desselben Jahres anmeldet, hat
  dasselbe Ende. Ist dieser Tag ein Sonntag (2028), ist bis zum nächsten Werktag offen.

**Annahmen (Lesarten):**
(1) Die Worte der Kurzbezeichnung zählt der Aufrufer; was ein Wort ist, ist nicht gerechnet. § 3 Abs 5 (Wählerevidenz, Wahlberechtigung der
Vertreter) wird bei der Zulassung mitgeprüft, obwohl § 4 Abs 2 nur § 3 Abs 2 und 3 nennt.
(2) § 4 Abs 1 („innerhalb von zwei Wochen“) ist eine Pflicht der Behörde ohne genannte Rechtsfolge und nicht gerechnet.
(3) Ob der Einleitungsantrag an einem freien 31. Dezember noch am nächsten Werktag rechtzeitig ist (§ 33 Abs 2 AVG), ist offen.

## Nicht modelliert

* Die Muster der Anlagen 1 bis 4, die Registrierung im Zentralen Wählerregister (§ 4 Abs 3 und 5), die elektronische Abgabe (§ 6 Abs 1 Z 1),
  die Aufbewahrung und Vernichtung der Formulare (§ 6 Abs 3) und die Zuständigkeit der Gemeinde (§ 6 Abs 6).
* Ob alte Unterstützungserklärungen gültig sind (§ 22 Abs 4): sie zählen für § 7 und § 15, `stattgeben` erhält die Summe als Eingabe.
* § 4 Abs 5: Nach Einbringung des Einleitungsantrags sind keine weiteren Unterstützungserklärungen online oder vorgemerkt möglich; und nach
  Ablauf der Frist des § 4 Abs 7 ist die Registrierung gelöscht. `darfUnterstuetzen` und `stattgeben` prüfen beides nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3 bis 7 K-VbegG 2023 (Anmeldung, Unterstützung, Einleitungsantrag) | `kurzbezeichnung_grenze`, `loeschung_grenze`, `zugelassen_gdw`, `einleitung_stattgeben_gdw`

namespace AustrianLawLean.KtnVbegG.Anmeldung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnVbegG.Volksbegehren

/-! ## Anmeldung (§§ 3, 4) -/

/-- Die Angaben einer Anmeldung (§ 3); keine Voreinstellungen. -/
structure Anmeldung where
  schriftlich : Bool
  /-- § 3 Abs 2 Z 1: Text als Gesetzesvorschlag oder Anregung. -/
  textGegeben : Bool
  /-- § 3 Abs 2 Z 2: Zahl der Worte der Kurzbezeichnung, 0 ohne Kurzbezeichnung. -/
  kurzbezeichnungWorte : Nat
  /-- § 3 Abs 2 Z 3: Bevollmächtigter und Stellvertreter mit Name, Beruf, Adresse und Unterschrift bezeichnet. -/
  vertreterBezeichnet : Bool
  /-- § 3 Abs 5: beide sind in der Wählerevidenz eingetragen und zum Landtag wahlberechtigt. -/
  vertreterWahlberechtigt : Bool
  /-- § 3 Abs 3: Begründung samt allfälliger Unterlagen angeschlossen. -/
  begruendung : Bool
  /-- § 3 Abs 6: Betrag, der gleichzeitig mit der Anmeldung bar erlegt wurde, in Cent. -/
  erlegtCent : Nat

/-- § 3 Abs 2 Z 2: eine Kurzbezeichnung mit höchstens drei Worten. -/
def kurzbezeichnungZulaessig (worte : Nat) : Bool := decide (1 ≤ worte ∧ worte ≤ 3)

/-- § 3 Abs 1 und 6: liegt überhaupt eine Anmeldung vor? Schriftlich und Kostenbeitrag erlegt. -/
def liegtVor (a : Anmeldung) : Bool :=
  a.schriftlich && !anmeldungScheitertAmBeitrag a.erlegtCent

/-- § 4 Abs 2: die Voraussetzungen des § 3 Abs 2 und 3 (mit Abs 5 als Voraussetzung an die Personen, die Abs 2 Z 3 meint). -/
def voraussetzungen (a : Anmeldung) : Bool :=
  a.textGegeben && kurzbezeichnungZulaessig a.kurzbezeichnungWorte && a.vertreterBezeichnet && a.vertreterWahlberechtigt && a.begruendung

/-- § 4 Abs 2: zulassen, wenn eine Anmeldung vorliegt und die Voraussetzungen erfüllt sind. -/
def zugelassen (a : Anmeldung) : Bool := liegtVor a && voraussetzungen a

/-- § 4 Abs 4: die elektronische Mitteilung über die Zulassung braucht eine angegebene E-Mail-Adresse und die Zustimmung. -/
def elektronischeMitteilung (emailAngegeben zugestimmt : Bool) : Bool := emailAngegeben && zugestimmt

/-- § 4 Abs 2: genau wenn Anmeldung vorliegt und alle Angaben da sind. -/
theorem zugelassen_gdw (a : Anmeldung) :
    zugelassen a = true ↔ a.schriftlich = true ∧ kostenbeitragCent ≤ a.erlegtCent ∧ a.textGegeben = true ∧
      1 ≤ a.kurzbezeichnungWorte ∧ a.kurzbezeichnungWorte ≤ 3 ∧ a.vertreterBezeichnet = true ∧ a.vertreterWahlberechtigt = true ∧
      a.begruendung = true := by
  simp only [zugelassen, liegtVor, voraussetzungen, kurzbezeichnungZulaessig, anmeldungScheitertAmBeitrag, Bool.and_eq_true,
    Bool.not_eq_true', decide_eq_false_iff_not, decide_eq_true_eq, Nat.not_lt]
  constructor
  · rintro ⟨⟨h1, h2⟩, ⟨⟨⟨h3, h4⟩, h5⟩, h6⟩, h7⟩
    exact ⟨h1, h2, h3, h4.1, h4.2, h5, h6, h7⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩
    exact ⟨⟨h1, h2⟩, ⟨⟨⟨h3, h4, h5⟩, h6⟩, h7⟩, h8⟩

/-- Drei Worte reichen, vier und keines nicht; 499,99 Euro sind keine Anmeldung. -/
theorem kurzbezeichnung_grenze :
    kurzbezeichnungZulaessig 3 = true ∧ kurzbezeichnungZulaessig 4 = false ∧ kurzbezeichnungZulaessig 1 = true ∧
    kurzbezeichnungZulaessig 0 = false ∧
    zugelassen ⟨true, true, 3, true, true, true, 50000⟩ = true ∧
    zugelassen ⟨true, true, 3, true, true, true, 49999⟩ = false ∧
    zugelassen ⟨true, true, 4, true, true, true, 50000⟩ = false ∧
    zugelassen ⟨true, true, 3, true, false, true, 50000⟩ = false ∧
    zugelassen ⟨true, true, 3, true, true, false, 50000⟩ = false := by
  decide

/-- Elektronisch nur mit Adresse und Zustimmung. -/
example : elektronischeMitteilung true true = true ∧ elektronischeMitteilung true false = false ∧
    elektronischeMitteilung false true = false := by
  decide

/-! ## Rücknahme und Löschung (§ 4 Abs 6, 7; § 5 Abs 4) -/

/-- § 4 Abs 6: die Anmeldung kann bis zur Einbringung des Einleitungsantrags zurückgezogen werden. -/
def anmeldungRuecknehmbar (einleitungsantragEingebracht : Bool) : Bool := !einleitungsantragEingebracht

/-- § 5 Abs 4: der Einleitungsantrag kann bis zur Entscheidung zurückgezogen werden. -/
def antragRuecknehmbar (eingebracht entschieden : Bool) : Bool := eingebracht && !entschieden

/-- § 4 Abs 7 Satz 1: letzter Tag für den Einleitungsantrag: 31. Dezember des Jahres nach der Anmeldung. -/
def letzterTagAntrag (anmeldung : Datum) : Datum := ⟨anmeldung.jahr + 1, 12, 31⟩

/-- § 4 Abs 7: Ist die Registrierung zu löschen? Ohne rechtzeitigen Antrag nach Ablauf des 31. Dezember des Folgejahres, oder wenn der
    Antrag unanfechtbar abgewiesen ist. `antrag` ist der Tag des Einleitungsantrags, falls gestellt. Ist der 31. Dezember ein freier Tag, ist
    bis zum nächsten Werktag `offen` (§ 33 Abs 2 AVG, Lesart). Anmeldungen vor dem 1. Juli 2025 sind `offen`. Eine zurückgezogene
    Anmeldung ist zu streichen (§ 4 Abs 6); was nach Rücknahme des Antrags (§ 5 Abs 4) gilt, sagt der Text nicht (`offen`). `none` bei
    unmöglichen Angaben: Anmeldung oder Antrag nach `heute`, Antrag vor der Anmeldung, zurückgezogene Anmeldung mit eingebrachtem Antrag
    (§ 4 Abs 6: nur bis zur Einbringung), Rücknahme oder Abweisung ohne Antrag. -/
def loeschung (anmeldung : Datum) (anmeldungZurueckgezogen : Bool) (antrag : Option Datum)
    (antragZurueckgezogen abweisungUnanfechtbar : Bool) (heute : Datum) : Option Wertung :=
  if Datum.lt heute anmeldung || antrag.any (fun a => Datum.lt a anmeldung || Datum.lt heute a)
      || (anmeldungZurueckgezogen && antrag.isSome) || ((antragZurueckgezogen || abweisungUnanfechtbar) && antrag.isNone) then none else some <|
  let verspaetet := (Fristende.rechtzeitigMitOderOhneVerschiebung (letzterTagAntrag anmeldung) (antrag.getD heute)).nicht
  if !Datum.le geltungsbeginn anmeldung then .offen
  else if anmeldungZurueckgezogen then .ja
  else if antragZurueckgezogen then .offen
  else match antrag with
    | none => verspaetet
    | some _ => if abweisungUnanfechtbar then .ja else verspaetet

/-- Anmeldung 2027: der 31. Dezember 2028 ist ein Sonntag, der 1. Jänner 2029 ein Feiertag: bis zum 2. Jänner 2029 ist `offen`, ab dem 3. ist
    ohne Antrag zu löschen. Anmeldung 2028 (31. Dezember 2029, ein Montag): ab dem 1. Jänner 2030 zu löschen. -/
theorem loeschung_grenze :
    loeschung ⟨2027, 1, 4⟩ false none false false ⟨2028, 12, 31⟩ = some .nein ∧
    loeschung ⟨2027, 1, 4⟩ false none false false ⟨2029, 1, 2⟩ = some .offen ∧
    loeschung ⟨2027, 1, 4⟩ false none false false ⟨2029, 1, 3⟩ = some .ja ∧
    loeschung ⟨2027, 12, 30⟩ false none false false ⟨2028, 12, 31⟩ = some .nein ∧
    loeschung ⟨2028, 1, 4⟩ false none false false ⟨2029, 12, 31⟩ = some .nein ∧
    loeschung ⟨2028, 1, 4⟩ false none false false ⟨2030, 1, 1⟩ = some .ja ∧
    loeschung ⟨2027, 1, 4⟩ false (some ⟨2028, 12, 31⟩) false false ⟨2029, 6, 1⟩ = some .nein ∧
    loeschung ⟨2027, 1, 4⟩ false (some ⟨2027, 6, 1⟩) false true ⟨2027, 7, 1⟩ = some .ja ∧
    loeschung ⟨2025, 6, 30⟩ false none false false ⟨2027, 1, 1⟩ = some .offen ∧
    loeschung ⟨2027, 1, 4⟩ true none false false ⟨2027, 3, 1⟩ = some .ja ∧
    loeschung ⟨2027, 1, 4⟩ false (some ⟨2027, 6, 1⟩) true false ⟨2027, 7, 1⟩ = some .offen ∧
    loeschung ⟨2027, 1, 4⟩ true (some ⟨2027, 6, 1⟩) false false ⟨2027, 7, 1⟩ = none ∧
    loeschung ⟨2027, 1, 4⟩ false (some ⟨2027, 1, 3⟩) false false ⟨2027, 7, 1⟩ = none ∧
    loeschung ⟨2027, 1, 4⟩ false (some ⟨2027, 1, 4⟩) false false ⟨2027, 7, 1⟩ = some .nein ∧
    loeschung ⟨2027, 1, 4⟩ false (some ⟨2027, 7, 2⟩) false false ⟨2027, 7, 1⟩ = none ∧
    loeschung ⟨2027, 1, 4⟩ false none true false ⟨2027, 7, 1⟩ = none ∧
    loeschung ⟨2027, 1, 4⟩ false none false true ⟨2027, 7, 1⟩ = none ∧
    loeschung ⟨2027, 1, 4⟩ false none false false ⟨2027, 1, 3⟩ = none := by
  decide +kernel

/-- Anmeldung, Antrag und heute am selben Tag sind möglich; eine Anmeldung am 1. Juli 2025 fällt schon unter das Gesetz. -/
example : loeschung ⟨2027, 1, 4⟩ false (some ⟨2027, 1, 4⟩) false false ⟨2027, 1, 4⟩ = some .nein ∧
    loeschung ⟨2025, 7, 1⟩ false none false false ⟨2025, 7, 1⟩ = some .nein := by decide +kernel

/-- Die Rücknahme der Anmeldung endet mit dem Antrag, die des Antrags mit der Entscheidung. -/
example : anmeldungRuecknehmbar false = true ∧ anmeldungRuecknehmbar true = false ∧ antragRuecknehmbar true false = true ∧
    antragRuecknehmbar true true = false ∧ antragRuecknehmbar false false = false := by
  decide

/-! ## Unterstützungserklärung (§ 6) -/

/-- Die Prüfung vor der Unterschrift bei der Gemeinde (§ 6 Abs 2, 4, 5). -/
structure Unterstuetzer where
  /-- § 6 Abs 2 und 4: Identität nachgewiesen, Zweifel behoben. -/
  identitaetGeklaert : Bool
  /-- In der Wählerevidenz einer Gemeinde eingetragen. -/
  inWaehlerevidenz : Bool
  /-- Zum Landtag wahlberechtigt. -/
  wahlberechtigt : Bool
  /-- Für dieses Volksbegehren schon eine Unterstützungserklärung abgegeben. -/
  schonAbgegeben : Bool

/-- § 6 Abs 2, 4 und 5: Darf die Person eine Unterstützungserklärung abgeben? -/
def darfUnterstuetzen (u : Unterstuetzer) : Bool :=
  u.identitaetGeklaert && u.inWaehlerevidenz && u.wahlberechtigt && !u.schonAbgegeben

/-- Nur wer alle drei Voraussetzungen erfüllt und noch nichts abgegeben hat. -/
example : darfUnterstuetzen ⟨true, true, true, false⟩ = true ∧ darfUnterstuetzen ⟨true, true, true, true⟩ = false ∧
    darfUnterstuetzen ⟨false, true, true, false⟩ = false ∧ darfUnterstuetzen ⟨true, false, true, false⟩ = false ∧
    darfUnterstuetzen ⟨true, true, false, false⟩ = false := by
  decide

/-! ## Einleitungsantrag (§§ 5, 7) -/

/-- § 5 Abs 2: Inhalt des Antrags: Text, Kurzbezeichnung und Vertreter laut Anmeldung samt Unterschriften. -/
structure Einleitungsantrag where
  textWieAngemeldet : Bool
  kurzbezeichnungWieAngemeldet : Bool
  vertreterMitUnterschriften : Bool
  /-- § 5 Abs 1: schriftlich. -/
  schriftlich : Bool

/-- § 7 Abs 2: stattgeben, wenn § 5 Abs 2 erfüllt ist und mindestens 2 000 Unterstützungserklärungen vorliegen; sonst abweisen.
    `none` vor dem 1. Juli 2025 (§ 22 Abs 3). `unterstuetzungen` zählt auch die gültigen Erklärungen aus der Zeit davor (§ 22 Abs 4). -/
def stattgeben (eingebracht : Datum) (a : Einleitungsantrag) (unterstuetzungen : Nat) : Option Bool :=
  if Datum.le geltungsbeginn eingebracht then
    some (a.schriftlich && a.textWieAngemeldet && a.kurzbezeichnungWieAngemeldet && a.vertreterMitUnterschriften
      && einleitungsAntragGenug unterstuetzungen)
  else none

/-- § 7 Abs 2: genau mit vollständigem Antrag und 2 000 Unterstützungen. -/
theorem einleitung_stattgeben_gdw (t : Datum) (a : Einleitungsantrag) (n : Nat) (h : Datum.le geltungsbeginn t = true) :
    stattgeben t a n = some true ↔ a.schriftlich = true ∧ a.textWieAngemeldet = true ∧ a.kurzbezeichnungWieAngemeldet = true ∧
      a.vertreterMitUnterschriften = true ∧ 2000 ≤ n := by
  obtain ⟨x, y, z, w⟩ := a
  cases x <;> cases y <;> cases z <;> cases w <;> simp [stattgeben, h, einleitungsAntragGenug, einleitungsMinimum]
  all_goals exact decide_eq_true_iff

/-- Grenzen: 2 000 und vollständig; 1 999; fehlender Text; vor dem 1. Juli 2025 keine Antwort. -/
theorem einleitung_grenzen :
    stattgeben ⟨2027, 3, 1⟩ ⟨true, true, true, true⟩ 2000 = some true ∧
    stattgeben ⟨2027, 3, 1⟩ ⟨true, true, true, true⟩ 1999 = some false ∧
    stattgeben ⟨2027, 3, 1⟩ ⟨false, true, true, true⟩ 5000 = some false ∧
    stattgeben ⟨2025, 6, 30⟩ ⟨true, true, true, true⟩ 5000 = none ∧
    stattgeben ⟨2025, 7, 1⟩ ⟨true, true, true, true⟩ 2000 = some true := by
  decide +kernel

end AustrianLawLean.KtnVbegG.Anmeldung
