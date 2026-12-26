import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Salzburger Gemeindeordnung 2019: Gemeindevorstehung und Ausspruch des Misstrauens

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Gemeindeordnung 2019, Gesetzesnummer 20001240, Fassung vom 26. Dezember 2026:
§ 31 (`LSB40023446`), § 39 (`LSB40023454`), § 41 (`LSB40023456`), § 50 (`LSB40023465`), alle seit 1. Jänner 2020. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 31 Abs 1:** „Unbesetzte Mandate, die nicht gemäß den §§ 85 und 86 der Salzburger Gemeindewahlordnung 1998 besetzt werden
  können, sowie Mandate solcher Mitglieder, die den Sitzungen der Gemeindevertretung ununterbrochen durch mehr als drei Monate
  ferngeblieben sind, bleiben bei der Berechnung der erforderlichen Zahl der anwesenden Mitglieder der Gemeindevertretung außer
  Betracht.“

Zitate:
* **§ 39 Abs 1:** „Die Gemeindevorstehung besteht aus der Bürgermeisterin oder dem Bürgermeister und weiteren Mitgliedern der
  Gemeindevertretung als Gemeinderätinnen und Gemeinderäten.“ „Die sich daraus ergebende Zahl der Gemeinderätinnen und
  Gemeinderäte erhöht sich jeweils um 1, wenn die Fraktion, der die Bürgermeisterin oder der Bürgermeister angehört, keinen
  Anspruch auf Vertretung in der Gemeindevorstehung hat.“ Die Staffel: 9 Mitglieder der Gemeindevertretung 4, 13: 5, 17: 6,
  19: 7, 21: 8, 25: 9.
* **§ 39 Abs 2:** „In Gemeinden mit mehr als 5.000 Einwohnern führt auch das zweitgereihte Mitglied (§ 40 Abs 6) diese
  Bezeichnung.“
* **§ 41 Abs 2:** „Die Nachwahl ist innerhalb von sechs Wochen nach der Erledigung des Mandats vorzunehmen.“
* **§ 50 Abs 1:** „Über diesen Misstrauensausspruch ist binnen zwei Monaten nach Beschlussfassung eine Bürgerabstimmung gemäß
  § 12 durchzuführen.“
* **§ 50 Abs 2:** „darf nur auf Grund eines schriftlichen Antrages von wenigstens einem Viertel der Mitglieder bei Anwesenheit
  von wenigstens zwei Drittel der Mitglieder gefasst werden. Zwischen der Einbringung des Antrages und der Beschlussfassung hat
  ein Zeitraum von wenigstens einer Woche zu liegen. Der Beschluss bedarf einer Mehrheit von wenigstens zwei Drittel der
  Mitglieder der Gemeindevertretung. Die Einberufung einer neuerlichen Sitzung, bei der die Beschlussfähigkeit jedenfalls
  gegeben ist (§ 31 Abs 2), ist nicht möglich.“
* **§ 50 Abs 3:** „Wird der Misstrauensausspruch der Gemeindevertretung durch die im Abs 1 vorgesehene Bürgerabstimmung
  bestätigt, scheidet die Bürgermeisterin oder des Bürgermeisters mit Ablauf des Tages“ (der Kundmachung) „aus dem Amt aus.“
  **§ 50 Abs 4:** „Findet der Misstrauensausspruch durch die Bürgerabstimmung nicht die erforderliche Mehrheit, gilt die Gemeindevertretung mit
  Ablauf des Tages als aufgelöst“ (der Kundmachung des Ergebnisses).
* **§ 12 Abs 3** (`LSB40023427`): „Lautet die unbedingte Mehrheit der abgegebenen gültigen Stimmen auf „Nein“, darf der der
  Abstimmung unterzogene Beschluss nicht mehr vollzogen werden.“

## Geltungsbeginn

Die Gemeindeordnung 2019 gilt in allen modellierten Bestimmungen seit 1. Jänner 2020 unverändert; die Staffeln (`grundzahl`, `vorstehung`, `vizebuergermeister`) haben keinen Stichtag, die Prüfungen mit Stichtag geben davor
`none` (die Vorgänger, die Gemeindeordnung 1994, ist nicht gelesen).

## Lesarten

* **Anwesenheitsbasis.** Die Ausnahme des § 31 Abs 1 für unbesetzte und lange abwesende Mandate wendet das Modell auch auf die
  zwei Drittel Anwesenheit an (Eingabe `basis`); die zwei Drittel Zustimmung rechnen von allen Mitgliedern (§ 50 Abs 2).
  Die schriftliche Form des Antrags ist Annahme.
* **Die Woche.** „ein Zeitraum von wenigstens einer Woche“ zwischen Einbringung und Beschluss: bei genau sieben Tagen Abstand ist
  offen, ob der Zeitraum reicht (nur sechs volle Tage liegen dazwischen); ab acht Tagen ja, bis sechs nein.
* **Die Bürgerabstimmung.** Das Ja bestätigt den Ausspruch. „erforderliche Mehrheit“ ist nach § 12 Abs 3 die unbedingte Mehrheit:
  Überwiegt Nein, gilt er als nicht bestätigt. Bei Stimmengleichheit ist die Folge `offen`: Man kann lesen, dass er dann „nicht
  die erforderliche Mehrheit“ findet (Auflösung), oder nach § 12 Abs 3, dass nur eine Nein-Mehrheit den Beschluss hindert.

## Rechtsprechung

VfGH 13. 10. 1998, G297/97 und G298/97 (VfSlg 15302), Volltext gelesen am 26. Dezember 2026: Der Misstrauensausspruch der
Gemeindevertretung mit nachfolgender Bürgerabstimmung (damals § 45 der Gemeindeordnung 1994, die Vorgängerin des § 50) ist mit
Art 117 Abs 6 und Art 118 Abs 5 B-VG vereinbar.

## Befunde

* **Scheitert die Bürgerabstimmung, fällt die Gemeindevertretung, nicht die Bürgermeisterin (`sbg_nicht_bestaetigt_loest_vertretung_auf`).**
* **Zwei Drittel der Mitglieder, nicht der Anwesenden (`sbg_beschluss_braucht_zwei_drittel_aller`).** Bei 21 Mitgliedern und 14
  Anwesenden braucht es alle 14.

## Nicht modelliert

* Die Frist von zwei Monaten für die Bürgerabstimmung (§ 50 Abs 1) steht in `SbgGO.Volksrechte.abstimmungstagZulaessig`.
* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen.
* Die Wahl der Gemeindevorstehung (§ 40), die Zusammensetzung und Aufteilung auf die Fraktionen, die beratenden Mitglieder
  (§ 39 Abs 3) und der Beginn der Amtsperiode (§ 41 Abs 1).
* Die Gemeindeversammlung vor der Bürgerabstimmung (§ 50 Abs 2), die Nachwahlen nach der Auflösung und die Geschäftsführung (§ 50 Abs 3 bis 5).
* Der Mandatsverlust nach § 42 und die Aberkennung des Amtes durch die Landesregierung.

-/

-- Modultabelle: §§ 39 Abs 1 und 2, 41 Abs 2, 50 SbgGO 2019 | `sbg_nicht_bestaetigt_loest_vertretung_auf`, `sbg_beschluss_braucht_zwei_drittel_aller`, `sbg_vorstehung_ohne_anspruch`

namespace AustrianLawLean.SbgGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)

/-- Beginn der modellierten Fassung. -/
def beginn : Datum := ⟨2020, 1, 1⟩

/-- § 39 Abs 1: Grundzahl der Mitglieder der Gemeindevorstehung nach der Zahl der Mitglieder der Gemeindevertretung. -/
def grundzahl : Nat → Option Nat
  | 9 => some 4
  | 13 => some 5
  | 17 => some 6
  | 19 => some 7
  | 21 => some 8
  | 25 => some 9
  | _ => none

/-- § 39 Abs 1: Die Zahl erhöht sich um 1, wenn die Fraktion der Bürgermeisterin keinen Anspruch auf Vertretung hat. -/
def vorstehung (vertretung : Nat) (bgmFraktionMitAnspruch : Bool) : Option Nat :=
  (grundzahl vertretung).map (fun g => if bgmFraktionMitAnspruch then g else g + 1)

/-- § 39 Abs 2: Zahl der Vizebürgermeisterinnen und Vizebürgermeister (ein oder zwei). -/
def vizebuergermeister (einwohner : Nat) : Nat := if 5000 < einwohner then 2 else 1

/-- § 50 Abs 2 Satz 1: Antrag von mindestens einem Viertel und Anwesenheit von mindestens zwei Dritteln der Mitglieder; basis ist die Zahl
der Mitglieder nach Abzug nach § 31 Abs 1 (*Lesart*). -/
def antragUndAnwesenheit (stichtag : Datum) (antragsteller anwesend basis mitglieder : Nat) : Option Wertung :=
  seit beginn stichtag (Wertung.und
    (pruefeZahl antragsteller mitglieder (mindestensEinTeil 4 antragsteller mitglieder))
    (if mitglieder < basis then .offen else pruefeZahl anwesend basis (mindestensZweiDrittel anwesend basis)))

/-- § 50 Abs 2 Satz 2: Zwischen Einbringung und Beschluss liegt wenigstens eine Woche (*Lesart* bei genau sieben Tagen). -/
def abstandGewahrt (einbringung beschluss : Datum) : Option Wertung :=
  seit beginn einbringung
    (if beschluss.jahr < 2000 then .offen
     else if einbringung.toTag + 8 ≤ beschluss.toTag then .ja
     else if einbringung.toTag + 7 ≤ beschluss.toTag then .offen else .nein)

/-- § 50 Abs 2 Satz 3: Mehrheit von wenigstens zwei Dritteln der Mitglieder; mehr Zustimmungen als Anwesende sind unmöglich. -/
def beschlussGefasst (stichtag : Datum) (ja anwesend mitglieder : Nat) : Option Wertung :=
  seit beginn stichtag
    (if anwesend < ja ∨ mitglieder < anwesend then .offen else pruefeZahl ja mitglieder (mindestensZweiDrittel ja mitglieder))

/-- § 41 Abs 2: Die Nachwahl ist binnen sechs Wochen nach der Erledigung des Mandats vorzunehmen. -/
def nachwahlRechtzeitig (erledigung wahl : Datum) : Option Wertung :=
  seit beginn erledigung (binnenTagen erledigung wahl 42)

/-- Folge der Bürgerabstimmung nach § 50 Abs 3 und 4. -/
inductive Folge where
  /-- Bestätigt: die Bürgermeisterin scheidet mit Ablauf des Tages der Kundmachung aus. -/
  | buergermeisterinScheidetAus
  /-- Nicht bestätigt: die Gemeindevertretung gilt als aufgelöst, das Amt bleibt. -/
  | vertretungAufgeloest
  /-- Stimmengleichheit. -/
  | offen
  deriving DecidableEq, Repr

/-- Ist das Misstrauen bestätigt? Bei Stimmengleichheit offen. -/
def bestaetigt (ja nein : Nat) : Wertung :=
  if nein < ja then .ja else if ja < nein then .nein else .offen

/-- Die Folge zum Ausgang der Abstimmung. -/
def folgeAus : Wertung → Folge
  | .ja => .buergermeisterinScheidetAus
  | .nein => .vertretungAufgeloest
  | .offen => .offen

/-- Flacher Ergebnistyp: nur `offen` wird verfeinert. -/
instance : Verfeinerbar Folge := Verfeinerbar.flach Folge.offen

/-- **Satz (Monotonie):** Entscheidet man die offene Frage der Bestätigung, ändert sich keine schon bestimmte Folge. -/
theorem sbg_folge_monoton : Monoton folgeAus := by
  intro a a' h
  change a = .offen ∨ a = a' at h
  show _ = Folge.offen ∨ _ = _
  rcases h with h | h
  · subst h
    exact Or.inl rfl
  · subst h
    exact Or.inr rfl

/-- § 50 Abs 3 und 4: ja und nein sind die gültigen Stimmen; die unbedingte Mehrheit entscheidet (§ 12 Abs 3). -/
def folge (stichtag : Datum) (ja nein : Nat) : Option Folge :=
  seit beginn stichtag (folgeAus (bestaetigt ja nein))

/-! ## Gemeindevorstehung -/

/-- Staffel: die genannten Größen und eine nicht genannte. -/
example : grundzahl 9 = some 4 ∧ grundzahl 17 = some 6 ∧ grundzahl 25 = some 9 ∧ grundzahl 15 = none := by decide

/-- Ohne Anspruch der Fraktion kommt ein Mitglied dazu, bei jeder Größe der Staffel. -/
theorem sbg_vorstehung_ohne_anspruch (v g : Nat) (h : grundzahl v = some g) :
    vorstehung v true = some g ∧ vorstehung v false = some (g + 1) := by
  simp [vorstehung, h]

example : vorstehung 13 true = some 5 ∧ vorstehung 13 false = some 6 := by decide

/-- Zwei Vizebürgermeister erst über 5.000 Einwohnern. -/
example : vizebuergermeister 5000 = 1 ∧ vizebuergermeister 5001 = 2 := by decide

/-! ## Misstrauen -/

/-- Bei 21 Mitgliedern: 6 Antragsteller und 14 Anwesende reichen, 5 oder 13 nicht. -/
example : antragUndAnwesenheit ⟨2026, 3, 1⟩ 6 14 21 21 = some .ja ∧ antragUndAnwesenheit ⟨2026, 3, 1⟩ 5 14 21 21 = some .nein ∧
    antragUndAnwesenheit ⟨2026, 3, 1⟩ 6 13 21 21 = some .nein ∧ antragUndAnwesenheit ⟨2026, 3, 1⟩ 6 12 18 21 = some .ja ∧
    antragUndAnwesenheit ⟨2026, 3, 1⟩ 6 11 18 21 = some .nein := by decide +kernel

/-- Bei 21 Mitgliedern und nur 14 Anwesenden muss jeder Anwesende zustimmen: 13 reichen nicht. -/
theorem sbg_beschluss_braucht_zwei_drittel_aller :
    beschlussGefasst ⟨2026, 3, 1⟩ 14 14 21 = some .ja ∧ beschlussGefasst ⟨2026, 3, 1⟩ 13 14 21 = some .nein ∧
    beschlussGefasst ⟨2026, 3, 1⟩ 15 14 21 = some .offen := by decide +kernel

/-- Eine Woche: am Montag, 2. März, eingebracht. -/
example : abstandGewahrt ⟨2026, 3, 2⟩ ⟨2026, 3, 8⟩ = some .nein ∧ abstandGewahrt ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = some .offen ∧
    abstandGewahrt ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = some .ja := by decide +kernel

/-- Scheitert die Abstimmung, wird die Gemeindevertretung aufgelöst, die Bürgermeisterin bleibt. -/
theorem sbg_nicht_bestaetigt_loest_vertretung_auf (ja nein : Nat) (h : ja < nein) :
    folge ⟨2026, 3, 1⟩ ja nein = some .vertretungAufgeloest := by
  have hb : beginn.le ⟨2026, 3, 1⟩ = true := by decide +kernel
  have h' : ¬ nein < ja := by omega
  simp [folge, folgeAus, bestaetigt, seit, hb, h', h]

example : folge ⟨2026, 3, 1⟩ 600 400 = some .buergermeisterinScheidetAus ∧ folge ⟨2026, 3, 1⟩ 400 600 = some .vertretungAufgeloest ∧
    folge ⟨2026, 3, 1⟩ 500 500 = some .offen := by decide +kernel

/-- Sechs Wochen für die Nachwahl: ab Montag, 2. März, bis Montag, 13. April. -/
example : nachwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some .ja ∧
    nachwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some .nein := by decide +kernel

/-- Vor 2020 sagt das Modell nichts. -/
example : folge ⟨2019, 12, 31⟩ 600 400 = none ∧ beschlussGefasst ⟨2019, 12, 31⟩ 14 14 21 = none := by decide +kernel

end AustrianLawLean.SbgGO.Vorstand
