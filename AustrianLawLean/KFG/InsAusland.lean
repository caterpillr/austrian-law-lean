import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Fristenhemmung

/-!
# Mit dem österreichischen Auto ins Ausland, Strafpost an ausländische Halter (§§ 80, 81, 84 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 80 (`NOR40030634`), § 81 (`NOR40277037`), § 84 (`NOR40277039`).

* **„A“ am Heck:** Mit dem blauen EU-Feld auf der Kennzeichentafel brauchen Sie keines. Bei Tafeln ohne dieses Feld ist es beim Verlassen Österreichs Pflicht.
* **Internationaler Zulassungsschein:** Er gilt ein Jahr. Sind Autofahrerklubs zur Ausstellung ermächtigt, stellen Sie den Antrag dort.
* **Strafe an jemanden im Ausland:** Kennt die Behörde nur das Kennzeichen, fragt sie den Halter im anderen EU-Staat ab. Das Schreiben muss bestimmte Angaben enthalten, auch in der Sprache des Zulassungsdokuments oder des Landes.
* **Seit wann:** § 80 gilt in dieser Fassung seit 1. November 2002, §§ 81 und 84 seit 24. April 2026. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §80`, `§81`, `§84` beim VwGH, nur Rechtssätze): 4, 0 und 4 Treffer. Sie betreffen den Strafvorwurf und frühere Fassungen des § 84 über Führerscheine, nicht die heutigen Regeln.

## Zweifel

* **Außerhalb der EU:** § 80 verlangt das „A“ mit EU-Kennzeichen nicht. Ob ein anderer Staat es verlangt, sagt das dortige Recht.
* **Letzter Tag:** Der internationale Zulassungsschein erlischt „ein Jahr nach dem Tag der Ausstellung“. Ob er an diesem Tag noch gilt, ist `offen`.
* **Frühjahr 2020:** Fristen, die damals liefen, können gehemmt gewesen sein (§ 132a, `KFG.Fristenhemmung`). Das Ergebnis ist dann `offen` statt `nein`.
* **Größe des Zeichens:** § 80 nennt nur Mindestmaße. Gibt es keine Tafel, darf das Zeichen auch auf dem Fahrzeug selbst sein.

## Nicht modelliert

* @nicht-modelliert 10011384/p80/t1/satz3: Senkrecht und vollständig sichtbar anbringen.
* @nicht-modelliert 10011384/p81/abs2/satz2: Aufzeichnungen über die Ausstellung.
* @nicht-modelliert 10011384/p81/abs3: Zuständig ist die Behörde am Hauptwohnsitz.
* @nicht-modelliert 10011384/p81/abs4: Ermächtigung der Klubs und Aufsicht.
* @nicht-modelliert 10011384/p84/abs6: Formular durch Verordnung.
* @nicht-modelliert 10011384/p84/abs7: Bericht an die Europäische Kommission.
* @nicht-modelliert 10011384/p84/abs8/satz2: Vorrang des automatischen Abrufs.
* Ausländische Fahrzeuge in Österreich: `KFG.AuslaendischesKennzeichen`. Automatischer Abruf: `KFG.Zulassungsevidenz`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 80, 81, 84 KFG: „A“ am Heck, internationaler Zulassungsschein, Schreiben an ausländische Halter nach einer Verkehrsübertretung | `a_schild_nur_ohne_eu_feld`, `internationaler_zulassungsschein_ein_jahr`, `schreiben_ins_ausland`

namespace AustrianLawLean.KFG.InsAusland

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- § 80 Satz 1: Braucht das österreichische Fahrzeug beim Verlassen Österreichs hinten ein „A“?
    * @key 10011384/p80/t1/satz1 -/
def aNoetig (blauesFeldMitA verlaesstOesterreich : Bool) : Bool := verlaesstOesterreich && !blauesFeldMitA

/-- Maße des Zeichens in Millimetern. -/
structure Zeichen where
  buchstabeHoch : Nat
  strich : Nat
  breit : Nat
  hoch : Nat
  deriving DecidableEq, Repr

/-- § 80 Satz 2: Ist das „A“ groß genug? Es ist schwarz auf einer weißen Ellipse.
    * @key 10011384/p80/t1/satz2 -/
def grossGenug (z : Zeichen) : Bool := decide (80 ≤ z.buchstabeHoch) && decide (10 ≤ z.strich) && decide (175 ≤ z.breit) && decide (115 ≤ z.hoch)

/-- § 80 Satz 4: Darf ein österreichisches Auto das Zeichen eines anderen Staates führen?
    * @key 10011384/p80/t1/satz4 -/
def fremdesZeichen : Bool := false

/-- § 81 Abs 1 und 2 Satz 1: Gilt der internationale Zulassungsschein am Tag `heute`? Jeder Besitzer eines österreichischen Zulassungsscheins bekommt ihn auf Antrag.
    * @key 10011384/p81/abs1
    * @key 10011384/p81/abs2/satz1 -/
def scheinGilt (ausgestellt heute : Datum) : Wertung :=
  let ende := ausgestellt.plusJahre 1
  if Datum.lt heute ausgestellt then .nein else Fristenhemmung.mitHemmung ausgestellt ende heute (if Datum.lt heute ende then .ja else if heute = ende then .offen else .nein)

/-- § 81 Abs 5: Kann der Antrag am Tag `heute` bei der Behörde gestellt werden? `klub`: Tag, an dem der Antrag beim ermächtigten Klub einlangte und noch nicht erledigt ist; `none` ohne Antrag.
    * @key 10011384/p81/abs5 -/
def antragBeiBehoerde (klubsErmaechtigt : Bool) (klub : Option Datum) (heute : Datum) : Bool :=
  !klubsErmaechtigt || match klub with
    | none => false
    | some k => Datum.lt (k.plusTage 7) heute

/-! ### Verfolgung über die Grenze (§ 84) -/

/-- § 84 Abs 1: Muss die Behörde den Halter über die Kontaktstelle abfragen? `katalog`: eine der gefährlichen Übertretungen des § 47a Abs 3, etwa zu schnelles Fahren.
    * @key 10011384/p84/abs1 -/
def halterAbfragen (katalog lenkerFestgestellt kennzeichenBekannt : Bool) : Bool := katalog && !lenkerFestgestellt && kennzeichenBekannt

/-- Inhalt des Schreibens an den ausländischen Halter. -/
structure Schreiben where
  uebertretung : Bool
  ortDatumUhrzeit : Bool
  rechtsvorschriftUndSanktion : Bool
  /-- Angaben zum Messgerät; `true` auch dann, wenn keines verwendet wurde. -/
  geraet : Bool
  /-- In der Sprache des Zulassungsdokuments oder einer Amtssprache des Zulassungsstaates. -/
  sprache : Bool
  /-- Das Schreiben verlangt auch die Bekanntgabe des Lenkers. -/
  mitLenkererhebung : Bool
  /-- Es nennt die Folgen, wenn der Lenker nicht oder falsch bekanntgegeben wird. -/
  folgenGenannt : Bool
  deriving DecidableEq, Repr

/-- § 84 Abs 2, 4 und 5: Enthält das Schreiben alles Nötige?
    * @key 10011384/p84/abs2/satz1
    * @key 10011384/p84/abs2/satz2
    * @key 10011384/p84/abs2/z1
    * @key 10011384/p84/abs2/z2
    * @key 10011384/p84/abs2/z3
    * @key 10011384/p84/abs2/z4
    * @key 10011384/p84/abs4/satz1
    * @key 10011384/p84/abs4/satz2
    * @key 10011384/p84/abs5 -/
def vollstaendig (s : Schreiben) : Bool :=
  s.uebertretung && s.ortDatumUhrzeit && s.rechtsvorschriftUndSanktion && s.geraet && s.sprache && (!s.mitLenkererhebung || s.folgenGenannt)

/-- § 84 Abs 3: Gilt das Schreiben als Anonymverfügung? `verordnung`: Für die Übertretung sind Anonymverfügungen vorgesehen. `erfordernisse`: Die Voraussetzungen des § 49a VStG sind eingehalten.
    * @key 10011384/p84/abs3 -/
def alsAnonymverfuegung (verordnung erfordernisse : Bool) : Bool := verordnung && erfordernisse

/-- § 84 Abs 8 Satz 1: Muss die Behörde einem Vertragsstaat auf Verlangen Auskunft geben über den österreichischen Zulassungsbesitzer? Andere Rechtsgründe und den Vorrang des automatischen Abrufs (Satz 2) prüft die Funktion nicht. Nötig ist ein Unfall mit dem Auto oder eine strafbare Verkehrsübertretung des Lenkers.
    * @key 10011384/p84/abs8/satz1 -/
def auskunftAnAusland (vertragsstaat unfall strafbar : Bool) : Bool := vertragsstaat && (unfall || strafbar)

/-! ### Sätze -/

/-- **„A“ am Heck:** Das blaue Feld auf der Tafel ersetzt es. In Österreich braucht es niemand. -/
theorem a_schild_nur_ohne_eu_feld : aNoetig true true = false ∧ aNoetig false true = true ∧ aNoetig false false = false ∧ fremdesZeichen = false := by decide

/-- **Größe:** Jedes Mindestmaß zählt für sich. -/
theorem a_schild_groesse :
    grossGenug ⟨80, 10, 175, 115⟩ = true ∧ grossGenug ⟨79, 10, 175, 115⟩ = false ∧ grossGenug ⟨80, 9, 175, 115⟩ = false ∧ grossGenug ⟨80, 10, 174, 115⟩ = false ∧ grossGenug ⟨80, 10, 175, 114⟩ = false := by decide

/-- **Internationaler Zulassungsschein:** Vom 1. Juni 2027 gilt er sicher bis 31. Mai 2028. Der 1. Juni ist offen, danach gilt er nicht mehr. -/
theorem internationaler_zulassungsschein_ein_jahr :
    scheinGilt ⟨2027, 6, 1⟩ ⟨2028, 5, 31⟩ = .ja ∧ scheinGilt ⟨2027, 6, 1⟩ ⟨2028, 6, 1⟩ = .offen ∧ scheinGilt ⟨2027, 6, 1⟩ ⟨2028, 6, 2⟩ = .nein ∧ scheinGilt ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ scheinGilt ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = .nein ∧
    scheinGilt ⟨2019, 4, 1⟩ ⟨2020, 4, 2⟩ = .offen := by decide +kernel

/-- **Klub oder Behörde:** Ist der Klub zuständig und eine Woche säumig, geht der Antrag auch bei der Behörde. -/
theorem zulassungsschein_klub_saeumig :
    antragBeiBehoerde true (some ⟨2027, 6, 1⟩) ⟨2027, 6, 8⟩ = false ∧ antragBeiBehoerde true (some ⟨2027, 6, 1⟩) ⟨2027, 6, 9⟩ = true ∧ antragBeiBehoerde true none ⟨2027, 6, 9⟩ = false ∧ antragBeiBehoerde false none ⟨2027, 6, 9⟩ = true := by decide +kernel

/-- **Abfrage im Ausland:** nur bei gefährlichen Übertretungen, wenn der Lenker nicht feststeht und das Kennzeichen bekannt ist. -/
theorem halter_abfragen : halterAbfragen true false true = true ∧ halterAbfragen true true true = false ∧ halterAbfragen false false true = false ∧ halterAbfragen true false false = false := by decide

/-- **Schreiben:** Fehlt eine Angabe oder die Sprache, ist es unvollständig. Wer nach dem Lenker fragt, muss auch die Folgen nennen. -/
theorem schreiben_ins_ausland :
    vollstaendig ⟨true, true, true, true, true, false, false⟩ = true ∧ vollstaendig ⟨false, true, true, true, true, false, false⟩ = false ∧ vollstaendig ⟨true, false, true, true, true, false, false⟩ = false ∧
    vollstaendig ⟨true, true, false, true, true, false, false⟩ = false ∧ vollstaendig ⟨true, true, true, false, true, false, false⟩ = false ∧ vollstaendig ⟨true, true, true, true, false, false, false⟩ = false ∧
    vollstaendig ⟨true, true, true, true, true, true, false⟩ = false ∧ vollstaendig ⟨true, true, true, true, true, true, true⟩ = true := by decide

/-- **Anonymverfügung und Auskunft:** Das Schreiben kann eine Anonymverfügung sein. Auskunft an einen Vertragsstaat ist zu geben nach einem Unfall oder einer strafbaren Übertretung. -/
theorem anonymverfuegung_und_auskunft :
    alsAnonymverfuegung true true = true ∧ alsAnonymverfuegung true false = false ∧ alsAnonymverfuegung false true = false ∧ auskunftAnAusland true true false = true ∧ auskunftAnAusland true false true = true ∧
    auskunftAnAusland true false false = false ∧ auskunftAnAusland false true true = false := by decide

end AustrianLawLean.KFG.InsAusland
