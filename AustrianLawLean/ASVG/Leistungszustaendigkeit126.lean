import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zuständigkeit, mehrfache Versicherung und Erkrankung im Ausland (§§ 126, 127, 128, 130 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 126 (`NOR12093605`), § 127
(`NOR12093606`), § 128 (`NOR40061148`), § 130 (`NOR40094989`).

Zitate:
* **§ 126 Abs 1 ASVG:** „Tritt während der Gewährung (des Ruhens) von Leistungen aus dem Versicherungsfall der Arbeitsunfähigkeit
  infolge Krankheit oder aus dem Versicherungsfall der Mutterschaft eine Änderung in der Versicherungszuständigkeit ein, so bleibt der
  frühere Versicherungsträger für den betreffenden Versicherungsfall weiter leistungszuständig.“
* **§ 128 ASVG:** „sind die Sachleistungen (die Erstattung von Kosten anstelle von Sachleistungen) für ein und denselben
  Versicherungsfall nur einmal zu gewähren, und zwar von dem Versicherungsträger, den die/der Versicherte zuerst in Anspruch nimmt.“
  „Die Barleistungen gebühren aus jeder der in Betracht kommenden Versicherungen.“
* **§ 130 Abs 1 Satz 1 und 3 ASVG:** „Hält sich eine in der Krankenversicherung pflichtversicherte Person im dienstlichen Auftrag im
  Ausland auf, so erhält sie für die Dauer des Auslandsaufenthaltes die ihr beim zuständigen Versicherungsträger zustehenden
  Leistungen vom Dienstgeber.“ „Solange der Dienstgeber das Entgelt im Sinne des § 49 Abs. 1, 3 und 4 weiter gewährt, beschränkt sich
  die vorstehende Verpflichtung des Dienstgebers auf die Sachleistungen.“
* **§ 130 Abs 2 ASVG:** „Der Dienstgeber hat binnen einem Monat den Eintritt des Versicherungsfalles dem Versicherungsträger
  mitzuteilen; dieser kann die Leistungen auch selbst erbringen.“
* **§ 130 Abs 3 Satz 2 ASVG:** „Als Ersatz der Kosten für Heilmittel ist höchstens ein Dreißigstel, für ärztliche Hilfe höchstens ein
  Zwanzigstel der Höchstbeitragsgrundlage (§ 45 Abs. 1) für jeden Kalendertag der Behandlungszeit zu bezahlen.“
* **§ 130 Abs 4 ASVG:** „Höchstsätze werden für jene Zeit verdoppelt, in welcher der Anspruch des Versicherten auf Krankengeld gemäß
  § 143 Abs. 1 Z. 3 zur Gänze ruht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §126‘ und ‚ASVG §127‘: 0 Treffer, § 128: 1, § 130: 6). VwGH und VfGH nicht
abgefragt.
* **OGH RS0083745** (`ECLI:AT:OGH0002:1995:RS0083745`): »Die Regelung des § 128 ASVG gilt nur bei mehrfacher Krankenversicherung nach den Bestimmungen des ASVG oder eines anderen Bundesgesetzes.«
* **OGH RS0114689** (`ECLI:AT:OGH0002:2000:RS0114689`): »§ 130 ASVG gilt insoweit nicht, als durch zwischenstaatliche Abkommen über soziale Sicherheit besondere Regelungen für den Fall der Erkrankung eines Versicherten im Ausland, di im anderen Vertragsstaat, getroffen wurden.«
* **OGH RS0115368** (`ECLI:AT:OGH0002:2001:RS0115368`): »Im Falle der Erkrankung eines im dienstlichen Auftrag im Ausland befindlichen Dienstnehmers trägt der Dienstgeber das Risiko der Differenz zwischen den tatsächlichen und den von der Versicherungsanstalt erstatteten Kosten.«

## Annahmen und Lesarten

* Die Höchstbeitragsgrundlage nach § 45 Abs 1 ist ein Betrag je Kalendertag (2026 231 €, 2027 247 €, Modul `ASVG.Beitragsgrundlage`);
  ein Dreißigstel davon ist der Satz je Behandlungstag, in Cent abgerundet. Für andere Jahre antwortet das Modul nicht.
* **Ausland:** In der EU, im EWR und in der Schweiz geht die Verordnung (EG) Nr. 883/2004 vor (insbesondere Art 17 bis 20), dazu die
  Richtlinie 2011/24/EU; mit manchen Staaten bestehen Abkommen über soziale Sicherheit (RS0114689). Dort antwortet das Modul `offen`.
* § 130 gilt nur im dienstlichen Auftrag; Erkrankungen im Urlaub behandeln andere Vorschriften (§§ 131, 150), nicht dieses Modul.
* Den Pflegekostenzuschuss für die Krankenanstalt (§ 150 Abs 2) rechnet das Modul nicht.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p130/abs3/satz4: Verweis auf den Pflegekostenzuschuss nach § 150 Abs 2, dort zu rechnen.
-/

-- Modultabelle: §§ 126, 127, 128, 130 ASVG (Zuständigkeit, Mehrfachversicherung, Ausland), OGH RS0083745, RS0114689, RS0115368 | `asvg_barleistung_aus_jeder`, `asvg_ausland_abkommen_offen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Leistungszustaendigkeit126

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.MaterielleFrist
open AustrianLawLean.ASVG.Krankengeld (Ruhen)
open AustrianLawLean.ASVG.Beitragsgrundlage (hbgTag2026 hbgTag2027)

/-! ## § 126: Wechsel der Zuständigkeit -/

/-- Welcher Versicherungsfall läuft. -/
inductive Laufend where
  | arbeitsunfaehigkeit
  | mutterschaft
  | krankheit134
  | sonstKrankheit
  deriving DecidableEq, Repr

/-- Wer nach dem Wechsel zuständig ist. -/
inductive Traeger where
  | frueherer
  | neuer
  /-- Der neue Träger, nach den für ihn geltenden Vorschriften (anderes Bundesgesetz). -/
  | neuerNachEigenemRecht
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 126: Arbeitsunfähigkeit und Mutterschaft bleiben beim früheren Träger, auch wenn die Leistungen ruhen; die Krankheit in den
Fällen des § 134 Abs 2 und 3 geht auf den neuen Träger über.
    @key 10008147/p126/abs1
    @key 10008147/p126/abs2/satz1
    @key 10008147/p126/abs2/satz2 -/
def zustaendig (l : Laufend) (neuerNachAnderemBundesgesetz : Bool) : Traeger :=
  match l with
  | .arbeitsunfaehigkeit => .frueherer
  | .mutterschaft => .frueherer
  | .krankheit134 => if neuerNachAnderemBundesgesetz then .neuerNachEigenemRecht else .neuer
  | .sonstKrankheit => .nichtGeregelt

theorem asvg_zustaendigkeit_wechsel (a : Bool) :
    zustaendig .arbeitsunfaehigkeit a = .frueherer ∧ zustaendig .mutterschaft a = .frueherer ∧
    zustaendig .krankheit134 false = .neuer ∧ zustaendig .krankheit134 true = .neuerNachEigenemRecht ∧
    zustaendig .sonstKrankheit a = .nichtGeregelt := by
  cases a <;> decide

/-! ## § 127: Satzungsänderungen -/

/-- § 127: Für schon eingetretene Versicherungsfälle kann die Mehrleistung erhöht, nicht herabgesetzt werden.
    @key 10008147/p127 -/
def mehrleistungNachAenderung (bereitsEingetreten : Bool) (bisher neu : Nat) : Nat :=
  if bereitsEingetreten then max bisher neu else neu

theorem asvg_keine_herabsetzung (b n : Nat) :
    b ≤ mehrleistungNachAenderung true b n ∧ mehrleistungNachAenderung false b n = n := by
  simp [mehrleistungNachAenderung, Nat.le_max_left]

/-! ## § 128: mehrfache Versicherung -/

/-- § 128: Sachleistungen (oder Kostenerstattung) für denselben Versicherungsfall nur einmal, vom zuerst in Anspruch genommenen
Träger.
    @key 10008147/p128/t1/satz1 -/
def sachleistungVon {α : Type} (inanspruchnahmen : List α) : Option α := inanspruchnahmen.head?

/-- § 128 Satz 2: Barleistungen gebühren aus jeder Versicherung; die Beträge sind die Ansprüche je Versicherung.
    @key 10008147/p128/t1/satz2 -/
def barleistung (jeVersicherung : List Nat) : Nat := jeVersicherung.sum

theorem asvg_barleistung_aus_jeder (a b : Nat) :
    barleistung [a, b] = a + b ∧ sachleistungVon [a, b] = some a := by
  simp [barleistung, sachleistungVon]

/-! ## § 130: Erkrankung im dienstlichen Auslandsaufenthalt -/

/-- Wo die Person sich aufhält. -/
inductive Aufenthaltsstaat where
  | euEwrSchweiz
  | abkommensstaat
  | sonstiger
  deriving DecidableEq, Repr

/-- § 130 Abs 1: Schuldet der Dienstgeber Leistungen? Nur für Pflichtversicherte im dienstlichen Auftrag und ihre Angehörigen, die
sich deshalb dort aufhalten; in EU, EWR, Schweiz und Abkommensstaaten `offen`.
    @key 10008147/p130/abs1/satz1
    @key 10008147/p130/abs1/satz2 -/
def dienstgeberLeistet (staat : Aufenthaltsstaat) (pflichtversichert dienstlich : Bool) : Wertung :=
  match staat with
  | .sonstiger => ofBool (pflichtversichert && dienstlich)
  | _ => if pflichtversichert && dienstlich then offen else nein

theorem asvg_ausland_abkommen_offen (p d : Bool) :
    dienstgeberLeistet .euEwrSchweiz true true = offen ∧ dienstgeberLeistet .abkommensstaat true true = offen ∧
    dienstgeberLeistet .sonstiger true true = ja ∧ dienstgeberLeistet .sonstiger false d = nein ∧
    dienstgeberLeistet .euEwrSchweiz p false = nein := by
  cases p <;> cases d <;> decide

/-- Sach- oder Barleistung. -/
inductive Leistungsart where
  | sach
  | bar
  deriving DecidableEq, Repr

/-- § 130 Abs 1 Satz 3: Läuft das Entgelt weiter, schuldet der Dienstgeber nur Sachleistungen, keine Barleistungen.
    @key 10008147/p130/abs1/satz3 -/
def vomDienstgeberGeschuldet (art : Leistungsart) (entgeltLaeuftWeiter : Bool) : Bool := art == .sach || !entgeltLaeuftWeiter

theorem asvg_bei_entgelt_nur_sachleistungen (e : Bool) :
    vomDienstgeberGeschuldet .sach e = true ∧ (vomDienstgeberGeschuldet .bar e = true ↔ e = false) := by
  cases e <;> decide

/-- § 130 Abs 2: Meldung des Versicherungsfalls binnen einem Monat; das Ende rückt von einem freien Tag auf den nächsten Werktag.
    @key 10008147/p130/abs2 -/
def meldungRechtzeitig (eintritt tag : Datum) : Wertung := inFrist (argKalender .offen) (eintritt.plusMonate 1) tag

/-- Eintritt am 2. November 2026: Die Frist endet am Mittwoch, 2. Dezember. Eintritt am 12. November: Der 12. Dezember ist ein
Samstag, die Frist endet am Montag, 14. Dezember. -/
theorem asvg_meldung_ein_monat :
    meldungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 2⟩ = ja ∧ meldungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 3⟩ = nein ∧
    meldungRechtzeitig ⟨2026, 11, 12⟩ ⟨2026, 12, 14⟩ = ja ∧ meldungRechtzeitig ⟨2026, 11, 12⟩ ⟨2026, 12, 15⟩ = nein := by
  decide +kernel

/-- Die Höchstbeitragsgrundlage je Kalendertag in Cent. -/
def hbgTag : Nat → Option Nat
  | 2026 => some hbgTag2026
  | 2027 => some hbgTag2027
  | _ => none

/-- Heilmittel oder ärztliche Hilfe. -/
inductive Kostenart where
  | heilmittel
  | aerztlicheHilfe
  deriving DecidableEq, Repr

/-- § 130 Abs 3 Satz 2 und Abs 4 (Abs 4 verlangt das Ruhen nach § 143 Abs 1 Z 3, die Weiterzahlung des Entgelts): Höchstsatz je Kalendertag der Behandlung: ein Dreißigstel (Heilmittel) oder ein Zwanzigstel
(ärztliche Hilfe) der Höchstbeitragsgrundlage; verdoppelt, solange das Krankengeld ganz ruht.
    @key 10008147/p130/abs3/satz2
    @key 10008147/p130/abs4 -/
def hoechstsatzJeTag (jahr : Nat) (art : Kostenart) (ruht : Ruhen) : Option Nat :=
  (hbgTag jahr).map fun h =>
    (h / match art with | .heilmittel => 30 | .aerztlicheHilfe => 20) * (if ruht = .ganz then 2 else 1)

/-- § 130 Abs 3 Satz 1: Der Träger erstattet dem Dienstgeber die Kosten, höchstens den Satz mal Tage.
    @key 10008147/p130/abs3/satz1 -/
def erstattung (jahr : Nat) (art : Kostenart) (ruht : Ruhen) (kostenCent behandlungstage : Nat) : Option Nat :=
  (hoechstsatzJeTag jahr art ruht).map fun s => min kostenCent (s * behandlungstage)

/-- 2026: 7,70 € (Heilmittel) und 11,55 € (ärztliche Hilfe) je Tag; verdoppelt nur bei ganzem Ruhen. -/
theorem asvg_hoechstsaetze_2026 :
    hoechstsatzJeTag 2026 .heilmittel .nein = some 770 ∧ hoechstsatzJeTag 2026 .aerztlicheHilfe .nein = some 1155 ∧
    hoechstsatzJeTag 2026 .aerztlicheHilfe .ganz = some 2310 ∧ hoechstsatzJeTag 2026 .aerztlicheHilfe .zurHaelfte = some 1155 ∧
    erstattung 2026 .heilmittel .nein 100000 10 = some 7700 ∧ erstattung 2026 .heilmittel .nein 5000 10 = some 5000 ∧
    hoechstsatzJeTag 2025 .heilmittel .nein = none := by decide

/-- § 130 Abs 3 Satz 3: Für Heilbehelfe höchstens die Kosten, die im Inland entstanden wären.
    @key 10008147/p130/abs3/satz3 -/
def erstattungHeilbehelf (kosten inlandKosten : Nat) : Nat := min kosten inlandKosten

theorem asvg_heilbehelf_inland_kappt (k i : Nat) : erstattungHeilbehelf k i ≤ i ∧ erstattungHeilbehelf k i ≤ k := by
  simp [erstattungHeilbehelf, Nat.min_le_left, Nat.min_le_right]

/-! ## Weitere Grenzfälle -/

example : hbgTag 2027 = some 24700 := by decide

/-- Endet die Monatsfrist am Karfreitag (3. April 2026), ist offen, ob sie auf den Dienstag nach Ostern rückt. -/
example : meldungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 7⟩ = offen := by decide +kernel

end AustrianLawLean.ASVG.Leistungszustaendigkeit126
