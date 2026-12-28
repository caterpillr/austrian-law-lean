import AustrianLawLean.OoeFwG.Dienstpflicht
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Flurverfassung.Fristen

/-!
# Oö. Feuerwehrgesetz 2015: Aufnahme, Austritt, Ausschluss, Feuerwehrkommando

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Feuerwehrgesetz 2015 (LGBl. Nr. 104/2014; Gesetzesnummer 20000798), Gesamtfassung abgerufen am
25. Dezember 2026, letzte Änderung LGBl. Nr. 44/2026. Dokumente: § 23 `LOO40025506`, § 24 `LOO40025507`,
§ 26 `LOO40026874`, § 27 `LOO40026875`, § 53 `LOO40020468`, die Übergangsbestimmungen (Art. II zu LGBl. Nr. 97/2019 und
Art. II zu LGBl. Nr. 95/2024) nach der Gesamtfassung.

## Geltungsbeginn

§§ 23 und 24 gelten in der modellierten Fassung seit 1. Dezember 2024 (LGBl. Nr. 95/2024; § 24 Abs 3 nur für Wahlen
nach dem Inkrafttreten, Art. II Abs 4), §§ 26 und 27 seit 1. Juli 2026 (LGBl. Nr. 44/2026). Die Funktionen mit Stichtag
geben für frühere Tage `none`. Die Suspendierung vom Amt und die Enthebungsgründe in dieser Form gab es vor dem 1. Juli
2026 nicht (§ 26 Abs 3 ließ nur die Enthebung wegen Pflichtverletzung zu, bei bestellten Mitgliedern auch wegen
Vertrauensverlusts oder Wegfalls des Bedarfs). Die Funktionsperiode der beim Inkrafttreten 2015 bestehenden Organe
endete mit 31. März 2018 (§ 53 Abs 3); erstes Wahljahr ist 2023 (Art. II Abs 2 zu LGBl. Nr. 97/2019).

Verglichen am 25. Dezember 2026 mit den Fassungen vor dem 1. Dezember 2024 (§§ 23, 24) und vor dem 1. Juli 2026 (§§ 26,
27): Die geänderten Regeln haben Stichtage; die Funktionen ohne Stichtag (Austritt, Mehrheit, Beginn der
provisorischen Bestellung u. a.) bilden unverändert gebliebene Regeln ab. Das Gesetz selbst gilt seit 1. Jänner 2015.

**§ 23 Abs 7 Oö. FWG 2015:** „Der Austritt eines Feuerwehrmitglieds ist jederzeit möglich; er wird vier Wochen nach
Einlangen einer schriftlichen Austrittserklärung bei der Feuerwehrkommandantin bzw. beim Feuerwehrkommandanten wirksam.“
**§ 24 Abs 1 Oö. FWG 2015 (Auszug):** „Als gewählt gilt, wer mehr als die Hälfte der abgegebenen gültigen Stimmen erhält.“
**§ 27 Abs 4 Oö. FWG 2015:** „Eine provisorische Bestellung gemäß Abs. 1 ist für längstens ein Jahr möglich.“

## Lesarten

* **Getilgte Verurteilung (§ 23 Abs 3 Z 4):** Eine nicht getilgte Verurteilung der genannten Art
  schließt die Aufnahme aus. Für den Ausschluss (Abs 9 Z 1) und die Enthebung (§ 26 Abs 3 Z 1) nennt das Gesetz die
  Tilgung nicht; das Modell wendet § 1 Abs 2 Tilgungsgesetz 1972 an.
* **Enthebung wegen Vorsatztat (§ 26 Abs 3 Z 1):** Sie verlangt eine Freiheitsstrafe jeder Höhe, der Ausschluss aus der
  Feuerwehr (§ 23 Abs 9 Z 1) mehr als ein Jahr (oder eine Vorsatztat gegen fremdes Vermögen).
* **Vier Wochen:** 28 Kalendertage ab dem Einlangen, ohne Verschiebung (kein Handlungsende).
* **Anfechtung und COVID-19 2020 (§ 24 Abs 5):** § 1 Abs 1 COVID-19-VwBG unterbricht Fristen in anhängigen
  Verwaltungsverfahren, § 2 Abs 1 Z 1 nimmt den 22. März bis 30. April 2020 aus der Zeit aus, in der ein
  verfahrenseinleitender Antrag zu stellen ist, § 6 Abs 1 erfasst Verwaltungsgerichte nur, soweit auch das AVG gilt. Ob die
  Anfechtung durch Gemeinderatsbeschluss bei der Landes-Feuerwehrleitung ein solcher Antrag ist, sagt keine dieser
  Bestimmungen; darum rechnet das Modell beide Enden (ungehemmt und ab dem 1. Mai 2020 neu, `mitCovid2020`), dazwischen
  `offen`.

**Verweis in Abs 9 Z 3:** § 23 Abs 9 Z 3 nennt die Dienststrafe „gemäß § 22 Abs. 2 Z 4“. Seit LGBl. Nr. 44/2026 ist
§ 22 Abs 2 Z 4 der Entzug von Berechtigungen und der Ausschluss Z 5; § 25 Abs 1 Z 4 nennt für das Kommando „Z 3 und 4“,
§ 22 Abs 5 dagegen „Z 3, 4 und 5“. Das Modell liest den Verweis des Abs 9 Z 3 weiter als Dienststrafe Ausschluss
(`dienststrafeAusschluss`); das ist eine Lesart. Übergangsbestimmungen dazu wurden in der Gesamtfassung nicht gefunden.

## Nicht modelliert

* § 23 Abs 2 (Beitritt, Ende durch Gelöbnisverweigerung), Abs 3 Satz 2, Abs 6 erster Satz (Reserve wegen
  Eignungsverlusts), Abs 11; § 25 Abs 1 (Abs 2 und 3: `OoeFwG.Funktionen`), §§ 28, 29 bis 32 (die Aufnahme bei Betriebsfeuerwehren nach § 30 steht in `OoeFwG.Funktionen`; `aufnahme` gilt für die Freiwillige
  Feuerwehr).
* § 20 Abs 2 bis 5, 7 und 8 (Abs 1 und 6 stehen in `OoeFwG.Funktionen`).
* § 24 Abs 6 (Verordnung), Abs 7 bis 9, § 26 Abs 2, 3d, 4 bis 6, § 27 Abs 2 und 3.
* Ob die Pflichten grob verletzt sind, ob ein begründeter Verdacht besteht, ob jemand mit dem Feuerwehrwesen vertraut
  und persönlich geeignet ist, was „hinreichende“ Gründe sind.

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 in den Entscheidungstexten (Suchworte ‚Oö. Feuerwehrgesetz‘ oder ‚Oö.
FWG‘: VwGH 2, LVwG 1, ordentliche Gerichte 8, VfGH 0 Treffer). Die Treffer betreffen die früheren Gesetze, andere
Bestimmungen oder die Unfallversicherung; keine legt die hier modellierten Regeln aus. Das Modell folgt dem Wortlaut.

## Befunde

* **Schwellen auseinander (`amt_frueher_als_mitgliedschaft`):** Eine Freiheitsstrafe von sechs Monaten wegen einer
  Vorsatztat (nicht gegen fremdes Vermögen) führt zur Enthebung vom Amt, aber nicht zum Ausschluss aus der Feuerwehr.
* **Zweijahresfrist:** Wer die Ausbildung nachzuholen erklärt, ist wählbar (`kommandant_grenzen_ooe`).
-/

-- Modultabelle: §§ 23, 24, 26, 27 Oö. FWG 2015 (Aufnahme, Austritt, Ausschluss, Suspendierung, Kommandantenwahl, Enthebung) | `amt_frueher_als_mitgliedschaft`, `kommandant_grenzen_ooe`, `wahljahr_grenzen`

namespace AustrianLawLean.OoeFwG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.OoeFwG.Dienstpflicht

/-- LGBl. Nr. 95/2024: Geltungsbeginn der Fassung der §§ 23 und 24. -/
def giltAbNovelle2024 : Datum := ⟨2024, 12, 1⟩

/-- LGBl. Nr. 44/2026: Geltungsbeginn der Fassung der §§ 6, 22, 26 und 27. -/
def giltAbNovelle2026 : Datum := ⟨2026, 7, 1⟩

/-! ## Aufnahme und Ausschluss (§ 23) -/

/-- Eine rechtskräftige Verurteilung durch ein inländisches Gericht. -/
structure Verurteilung where
  vorsatz : Bool
  /-- Freiheitsstrafe in vollen Monaten, 0 bei Geldstrafe. -/
  monate : Nat
  zusatzTage : Nat
  gegenFremdesVermoegen : Bool
  getilgt : Bool
  deriving DecidableEq, Repr

/-- § 23 Abs 3 Z 4 und Abs 9 Z 1: eine Verurteilung wegen Vorsatztat zu mehr als einjähriger Freiheitsstrafe, oder
wegen sonstiger Vorsatztat gegen fremdes Vermögen. -/
def schwereVerurteilung (v : Verurteilung) : Bool :=
  v.vorsatz && (decide (12 < v.monate) || (v.monate == 12 && decide (0 < v.zusatzTage)) || v.gegenFremdesVermoegen)

structure Bewerber where
  alter : Nat
  andereFreiwilligeFeuerwehr : Bool
  gesundheitlichGeeignet : Wertung := .offen
  verurteilungen : List Verurteilung
  zustimmungVertreter : Bool
  deriving DecidableEq, Repr

/-- § 23 Abs 2 und 3: Aufnahme als aktives Mitglied. Nicht schon Mitglied einer anderen Freiwilligen Feuerwehr,
gesundheitlich geeignet, 16 vollendet, keine (nicht getilgte) schwere Verurteilung; Minderjährige mit schriftlicher
Zustimmung. Vor dem 1. Dezember 2024 `none`. -/
def aufnahme (b : Bewerber) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2024 then none else
  some (Wertung.und (Wertung.ofBool (ooeAufnahmeAlter b.alter && !b.andereFreiwilligeFeuerwehr &&
    !b.verurteilungen.any (fun v => schwereVerurteilung v && !v.getilgt) &&
    (decide (18 ≤ b.alter) || b.zustimmungVertreter))) b.gesundheitlichGeeignet)

/-- § 23 Abs 7: Austritt wird vier Wochen nach Einlangen der schriftlichen Erklärung wirksam. -/
def austrittWirksam (einlangen : Datum) : Datum := Datum.plusTage einlangen 28

/-- § 23 Abs 9: Gründe des Ausschlusses, den das Kommando mit Bescheid zu verfügen hat (Pflicht): schwere
und nicht getilgte Verurteilung (Z 1; § 1 Abs 2 Tilgungsgesetz 1972), Beeinträchtigung der Kameradschaft oder Schädigung des Ansehens (Z 2, Wertung), Dienststrafe (Z 3).
Vor dem 1. Dezember 2024 `none`. -/
def ausschlussPflicht (verurteilungen : List Verurteilung) (schaedigung : Wertung) (dienststrafeAusschluss : Bool)
    (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2024 then none else
  some (Wertung.oder (Wertung.ofBool (verurteilungen.any (fun v => schwereVerurteilung v && !v.getilgt) || dienststrafeAusschluss)) schaedigung)

/-- § 23 Abs 10: Wegen eines eingeleiteten Strafverfahrens über eine Tat des Abs 9 Z 1 **kann** suspendiert werden. -/
def suspendierungMitgliedMoeglich (strafverfahrenEingeleitet tatNachAbs9Z1 : Bool) : Bool :=
  strafverfahrenEingeleitet && tatNachAbs9Z1

/-- § 23 Abs 6 Satz 2: Beurlaubung auf Antrag, wenn die Verhinderung mindestens sechs Monate dauert (Pflicht des
Kommandos). -/
def zuBeurlauben (antrag : Bool) (verhinderungMonate : Nat) : Bool := antrag && decide (6 ≤ verhinderungMonate)

/-! ## Feuerwehrkommando (§§ 24, 26, 27) -/

/-- § 24 Abs 1 und Art. II Abs 2 zu LGBl. Nr. 97/2019: die Wahlen am Ende der Funktionsperiode finden alle fünf Jahre
statt, erstmals 2023. `false` für frühere Jahre sagt nichts über Wahlen vor 2023. -/
def wahljahr (jahr : Nat) : Bool := decide (2023 ≤ jahr) && (jahr - 2023) % 5 == 0

/-- § 24 Abs 1a: rechtzeitig, wenn im Wahljahr bis 30. April gewählt wird; ob ein freier 30. April das Ende
verschiebt, ist offen. Nur für die Wahlen am Ende der Funktionsperiode; Nachbesetzungen (§ 26 Abs 4) und Wahlen nach
Abs 1b erfasst die Funktion nicht. -/
def wahlRechtzeitig (wahltag : Datum) : Option Wertung :=
  if Datum.lt wahltag giltAbNovelle2024 then none
  else some (Wertung.und (Wertung.ofBool (wahljahr wahltag.jahr))
    (rechtzeitigMitOderOhneVerschiebung ⟨wahltag.jahr, 4, 30⟩ wahltag))

/-- § 24 Abs 1b: bei Neugründung oder Fusionierung ist binnen drei Monaten nach der Eintragung zu wählen; an freien
Tagen offen, welche Regel verschiebt. Vor dem 1. Dezember 2024 `none`. -/
def neugruendungsWahlRechtzeitig (eintragung wahl : Datum) : Option Wertung :=
  if Datum.lt eintragung giltAbNovelle2024 then none
  else some (rechtzeitigAvgOderArt5 (Datum.plusMonate eintragung 3) wahl)

/-- § 24 Abs 1: mehr als die Hälfte der abgegebenen gültigen Stimmen. -/
def gewaehlt (stimmen gueltige : Nat) : Bool := decide (stimmen ≤ gueltige) && decide (gueltige < 2 * stimmen)

structure Kandidat where
  aktivJahreGesamt : Nat
  aktivJahreDieserFeuerwehr : Nat
  vertrautUndGeeignet : Wertung := .offen
  ausbildungAbgelegt : Bool
  leitendInAndererOrganisation : Bool
  /-- § 24 Abs 2 Z 1: zum Zeitpunkt des Anlegens des Wählerverzeichnisses aktives Mitglied dieser Feuerwehr (nicht
  Reserve). -/
  aktivBeiAnlegenDesWaehlerverzeichnisses : Bool
  /-- § 24 Abs 3: Erklärung, die Ausbildung binnen zwei Jahren bzw. die Unvereinbarkeit binnen sechs Monaten zu
  beheben. -/
  erklaerungAusbildung : Bool
  erklaerungOrganisation : Bool
  deriving DecidableEq, Repr

/-- § 24 Abs 2 und 3: Wählbarkeit zum Feuerwehrkommandanten oder Stellvertreter. Fehlen Z 3 oder 4, genügt die
Erklärung. Vor dem 1. Dezember 2024 `none`. -/
def waehlbarKommandant (k : Kandidat) (wahltag : Datum) : Option Wertung :=
  if Datum.lt wahltag giltAbNovelle2024 then none else
  some (Wertung.und (Wertung.ofBool (decide (5 ≤ k.aktivJahreGesamt) && decide (1 ≤ k.aktivJahreDieserFeuerwehr) &&
    k.aktivBeiAnlegenDesWaehlerverzeichnisses &&
    (k.ausbildungAbgelegt || k.erklaerungAusbildung) &&
    (!k.leitendInAndererOrganisation || k.erklaerungOrganisation))) k.vertrautUndGeeignet)

/-- § 24 Abs 4: wählbar als Schrift- oder Kassenführer sind volljährige aktive Mitglieder und Reservemitglieder, die
geeignet sind. Vor dem 1. Dezember 2024 `none`. -/
def waehlbarSchriftOderKasse (aktiv reserve : Bool) (alter : Nat) (geeignet : Wertung) (wahltag : Datum) :
    Option Wertung :=
  if Datum.lt wahltag giltAbNovelle2024 then none else
  some (Wertung.und (Wertung.ofBool ((aktiv && decide (18 ≤ alter)) || reserve)) geeignet)

/-- § 24 Abs 5: die Anfechtung durch Gemeinderatsbeschluss ist binnen sechs Wochen nach der Wahl möglich;
an freien Tagen ist offen, welche Regel verschiebt. Kein Stichtag. Berührt die Frist die Zeit vom 22. März bis 30. April
2020, liegt das Ende zwischen dem ungehemmten und dem der ab dem 1. Mai 2020 neu laufenden Frist (Lesart im Dateikopf). -/
def anfechtungRechtzeitig (wahltag anfechtung : Datum) : Wertung :=
  (Flurverfassung.Fristen.mitCovid2020 wahltag fun b => endeAvgOderArt5 (Datum.plusTage b 42)).rechtzeitig
    anfechtung.toTag

/-- § 26 Abs 3: Gründe der Enthebung eines gewählten Mitglieds: jede rechtskräftige Freiheitsstrafe wegen einer
Vorsatztat oder eine Vorsatztat gegen fremdes Vermögen (Z 1); grobe Pflichtverletzung (Z 2) oder schwerwiegende Gründe
(Z 3) als Wertungen. Getilgte Verurteilungen zählen nicht (§ 1 Abs 2 Tilgungsgesetz 1972). Vor dem 1. Juli 2026 `none`. -/
def enthebungGrund (verurteilungen : List Verurteilung) (pflichtverletzung schwerwiegend : Wertung)
    (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAbNovelle2026 then none else
  some (Wertung.oder (Wertung.ofBool (verurteilungen.any
      (fun v => !v.getilgt && v.vorsatz && (decide (0 < v.monate) || decide (0 < v.zusatzTage) || v.gegenFremdesVermoegen))))
    (Wertung.oder pflichtverletzung schwerwiegend))

inductive Suspendierung where
  /-- § 26 Abs 3a: ist zu verfügen. -/
  | pflicht
  /-- § 26 Abs 3b: kann verfügt werden. -/
  | moeglich
  | nichtVorgesehen
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 3a und 3b: Suspendierung eines Kommandomitglieds. Untersuchungshaft oder begründeter Verdacht nach Abs 3
Z 2 oder 3 (Wertung) verpflichten, ein Strafverfahren über eine qualifizierte Vorsatztat erlaubt. Vor dem 1. Juli 2026
`none`. -/
def suspendierungKommando (untersuchungshaft : Bool) (verdachtPflichtverletzung : Wertung)
    (strafverfahrenQualifiziert : Bool) (stichtag : Datum) : Option Suspendierung :=
  if Datum.lt stichtag giltAbNovelle2026 then none else
  some (match untersuchungshaft, verdachtPflichtverletzung with
    | true, _ => .pflicht
    | false, .ja => .pflicht
    | false, .nein => if strafverfahrenQualifiziert then .moeglich else .nichtVorgesehen
    | false, .offen => .offen)

/-- § 27 Abs 1: provisorische Bestellung, wenn die Wahl binnen sechs Monaten nicht zustande kommt; das Ergebnis ist das
rechnerische Ende der sechs Monate. -/
def provisorischAb (beginnDerFrist : Datum) : Datum := Datum.plusMonate beginnDerFrist 6

/-- § 27 Abs 4: längstens ein Jahr, eine weitere provisorische Bestellung ist unzulässig. Nach Art II Abs 5 zu
LGBl. Nr. 95/2024 nur für Bestellungen seit dem 1. Dezember 2024; davor `none`. -/
def provisorischHoechstens (bestellt : Datum) : Option Datum :=
  if Datum.lt bestellt giltAbNovelle2024 then none else some (Datum.plusJahre bestellt 1)

/-! ## Sätze -/

private def muster : Bewerber := ⟨20, false, .ja, [], false⟩

theorem aufnahme_beispiele_ooe :
    aufnahme muster ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with alter := 16 } ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with alter := 16, zustimmungVertreter := true } ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with alter := 15, zustimmungVertreter := true } ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with andereFreiwilligeFeuerwehr := true } ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with verurteilungen := [⟨true, 2, 0, true, false⟩] } ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme { muster with verurteilungen := [⟨true, 2, 0, true, true⟩] } ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with verurteilungen := [⟨true, 12, 0, false, false⟩] } ⟨2026, 1, 1⟩ = some .ja ∧
    aufnahme { muster with verurteilungen := [⟨true, 12, 1, false, false⟩] } ⟨2026, 1, 1⟩ = some .nein ∧
    aufnahme muster ⟨2024, 11, 30⟩ = none := by decide

/-- **Amt früher weg als Mitgliedschaft:** sechs Monate Freiheitsstrafe wegen Vorsatz (kein Vermögensdelikt). -/
theorem amt_frueher_als_mitgliedschaft :
    enthebungGrund [⟨true, 6, 0, false, false⟩] .nein .nein ⟨2026, 7, 1⟩ = some .ja ∧
    ausschlussPflicht [⟨true, 6, 0, false, false⟩] .nein false ⟨2026, 7, 1⟩ = some .nein := by decide

/-- Geldstrafe wegen Vorsatz ist kein Enthebungsgrund nach Z 1, außer gegen fremdes Vermögen; die anderen Gründe bleiben
Wertungen; vor dem 1. Juli 2026 `none`. -/
theorem enthebung_grenzen :
    enthebungGrund [⟨true, 0, 0, false, false⟩] .nein .nein ⟨2026, 7, 1⟩ = some .nein ∧
    enthebungGrund [⟨true, 0, 0, true, false⟩] .nein .nein ⟨2026, 7, 1⟩ = some .ja ∧
    enthebungGrund [⟨true, 24, 0, true, true⟩] .nein .nein ⟨2026, 7, 1⟩ = some .nein ∧
    ausschlussPflicht [⟨true, 24, 0, true, true⟩] .nein false ⟨2026, 7, 1⟩ = some .nein ∧
    enthebungGrund [] .offen .nein ⟨2026, 7, 1⟩ = some .offen ∧
    enthebungGrund [⟨true, 6, 0, false, false⟩] .nein .nein ⟨2026, 6, 30⟩ = none := by decide

example : ausschlussPflicht [] .ja false ⟨2026, 1, 1⟩ = some .ja ∧ ausschlussPflicht [] .nein true ⟨2026, 1, 1⟩ = some .ja ∧
    suspendierungMitgliedMoeglich true true = true ∧ suspendierungMitgliedMoeglich true false = false ∧
    zuBeurlauben true 6 = true ∧ zuBeurlauben true 5 = false ∧ zuBeurlauben false 12 = false := by decide

/-- Vier Wochen nach dem Einlangen am 1. März: wirksam am 29. März. -/
theorem austritt_beispiel : austrittWirksam ⟨2027, 3, 1⟩ = ⟨2027, 3, 29⟩ := by decide +kernel

/-- Wahljahre sind 2023, 2028, 2033; der 30. April 2028 ist ein Sonntag und der 1. Mai Feiertag. -/
theorem wahljahr_grenzen :
    wahljahr 2023 = true ∧ wahljahr 2028 = true ∧ wahljahr 2027 = false ∧ wahljahr 2018 = false ∧
    wahlRechtzeitig ⟨2028, 4, 28⟩ = some .ja ∧ wahlRechtzeitig ⟨2028, 5, 2⟩ = some .offen ∧
    wahlRechtzeitig ⟨2028, 5, 3⟩ = some .nein ∧ wahlRechtzeitig ⟨2027, 4, 1⟩ = some .nein ∧
    wahlRechtzeitig ⟨2023, 3, 1⟩ = none := by decide +kernel

/-- Ab 2023 kehrt das Wahljahr alle fünf Jahre wieder. -/
theorem wahljahr_periode_ooe (jahr : Nat) (h : 2023 ≤ jahr) : wahljahr (jahr + 5) = wahljahr jahr := by
  unfold wahljahr
  have h5 : jahr + 5 - 2023 = jahr - 2023 + 5 := by omega
  have h' : 2023 ≤ jahr + 5 := by omega
  rw [h5]
  simp [h, h', Nat.add_mod_right]

example : wahljahr (2023 + 5) = wahljahr 2023 := by decide

/-- Handlungsfristen: 13. Mai 2028 ist ein Samstag, der 28. Februar 2027 ein Sonntag. -/
theorem fristen_beispiele_ooe :
    anfechtungRechtzeitig ⟨2028, 4, 1⟩ ⟨2028, 5, 12⟩ = .ja ∧ anfechtungRechtzeitig ⟨2028, 4, 1⟩ ⟨2028, 5, 15⟩ = .ja ∧
    anfechtungRechtzeitig ⟨2028, 4, 1⟩ ⟨2028, 5, 16⟩ = .nein ∧
    anfechtungRechtzeitig ⟨2028, 4, 4⟩ ⟨2028, 5, 16⟩ = .ja ∧ anfechtungRechtzeitig ⟨2028, 4, 4⟩ ⟨2028, 5, 17⟩ = .nein ∧
    neugruendungsWahlRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    neugruendungsWahlRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = some .nein ∧
    neugruendungsWahlRechtzeitig ⟨2024, 11, 30⟩ ⟨2025, 1, 1⟩ = none ∧
    provisorischAb ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩ ∧ provisorischHoechstens ⟨2028, 2, 29⟩ = some ⟨2029, 2, 28⟩ ∧
    anfechtungRechtzeitig ⟨2020, 2, 20⟩ ⟨2020, 4, 2⟩ = .ja ∧ anfechtungRechtzeitig ⟨2020, 2, 20⟩ ⟨2020, 4, 10⟩ = .offen ∧
    anfechtungRechtzeitig ⟨2020, 2, 20⟩ ⟨2020, 6, 16⟩ = .nein := by
  decide +kernel

example : gewaehlt 11 20 = true ∧ gewaehlt 10 20 = false ∧ gewaehlt 21 20 = false := by decide

theorem kommandant_grenzen_ooe :
    waehlbarKommandant ⟨5, 1, .ja, true, false, true, false, false⟩ ⟨2028, 3, 1⟩ = some .ja ∧
    waehlbarKommandant ⟨4, 1, .ja, true, false, true, false, false⟩ ⟨2028, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨5, 0, .ja, true, false, true, false, false⟩ ⟨2028, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨5, 1, .ja, false, false, true, false, false⟩ ⟨2028, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨5, 1, .ja, false, false, true, true, false⟩ ⟨2028, 3, 1⟩ = some .ja ∧
    waehlbarKommandant ⟨5, 1, .ja, true, true, true, false, false⟩ ⟨2028, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨5, 1, .ja, true, true, true, false, true⟩ ⟨2028, 3, 1⟩ = some .ja ∧
    waehlbarKommandant ⟨5, 1, .offen, true, false, true, false, false⟩ ⟨2028, 3, 1⟩ = some .offen ∧
    waehlbarKommandant ⟨9, 9, .ja, true, false, true, false, false⟩ ⟨2024, 1, 1⟩ = none ∧
    waehlbarKommandant ⟨9, 9, .ja, true, false, false, false, false⟩ ⟨2028, 3, 1⟩ = some .nein ∧
    waehlbarKommandant ⟨5, 1, .ja, true, false, true, false, false⟩ ⟨2024, 12, 1⟩ = some .ja ∧
    waehlbarKommandant ⟨5, 1, .ja, true, false, true, false, false⟩ ⟨2024, 11, 30⟩ = none := by decide

example : waehlbarSchriftOderKasse true false 18 .ja ⟨2027, 1, 1⟩ = some .ja ∧
    waehlbarSchriftOderKasse true false 17 .ja ⟨2027, 1, 1⟩ = some .nein ∧
    waehlbarSchriftOderKasse false true 70 .ja ⟨2027, 1, 1⟩ = some .ja ∧
    waehlbarSchriftOderKasse true false 18 .ja ⟨2024, 11, 30⟩ = none := by decide

theorem suspendierung_grenzen :
    suspendierungKommando true .nein false ⟨2026, 7, 1⟩ = some .pflicht ∧
    suspendierungKommando false .ja false ⟨2026, 7, 1⟩ = some .pflicht ∧
    suspendierungKommando false .nein true ⟨2026, 7, 1⟩ = some .moeglich ∧
    suspendierungKommando false .nein false ⟨2026, 7, 1⟩ = some .nichtVorgesehen ∧
    suspendierungKommando false .offen true ⟨2026, 7, 1⟩ = some .offen ∧
    suspendierungKommando true .ja true ⟨2026, 6, 30⟩ = none := by decide

end AustrianLawLean.OoeFwG.Mitglieder
