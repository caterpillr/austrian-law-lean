import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung
import AustrianLawLean.SMG.Gesundheit

/-!
# Suchtmittelgesetz: Strafanzeige durch die Bezirksverwaltungsbehörde (§ 14 SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 14 (`NOR40193985`).

Zitate:
* **§ 14 SMG:**
  * § 14 Abs 1 Satz 1: „Steht eine Person, die Suchtgift missbraucht, im Verdacht, eine Straftat nach § 27 Abs. 1 oder 2 begangen zu haben, so hat die Bezirksverwaltungsbehörde nur dann Strafanzeige zu erstatten, wenn sich die Person den notwendigen, zweckmäßigen, ihr nach den Umständen möglichen und zumutbaren und nicht offenbar aussichtslosen gesundheitsbezogenen Maßnahmen gemäß § 11 Abs. 2 nicht unterzieht.“
  * § 14 Abs 1 Satz 2: „Eine Strafanzeige ist von der Bezirksverwaltungsbehörde auch dann zu erstatten, wenn sich die betreffende Person der notwendigen Untersuchung gemäß § 12 Abs. 1 nicht unterzieht.“
  * § 14 Abs 1 Satz 3: „Ist der Staatsanwaltschaft der Verdacht bereits bekannt (Abtretungsbericht, § 13 Abs. 2b), so sind ihr derartige Weigerungen lediglich mitzuteilen.“
  * § 14 Abs 1 Satz 4: „Besteht Grund zur Annahme, dass die Voraussetzungen des § 35 vorliegen, so hat die Bezirksverwaltungsbehörde statt einer Strafanzeige oder Mitteilung sogleich eine Stellungnahme nach § 35 Abs. 3 Z 2 zu erstatten.“
  * § 14 Abs 2: „Die Kriminalpolizei hat der Bezirksverwaltungsbehörde als Gesundheitsbehörde die von ihnen wegen des Verdachts einer Straftat nach den §§ 27, 28 oder 28a an die Staatsanwaltschaft erstatteten Berichte auf dem in § 24a Abs. 1 vorgegebenen Weg unverzüglich mitzuteilen.“
  * § 14 Abs 3: „Eine Anzeige oder Stellungnahme gemäß § 14 Abs. 1 ist nicht zu erstatten, wenn der Verdacht sich ausschließlich auf eine Meldung gemäß § 8a Abs. 1 oder Abs. 4 gründet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze zu § 14): 0 Treffer.

## Spannungen

Keine.

## Befunde

* **Ohne Verweigerung keine Anzeige (`smgOhneVerweigerungKeineAnzeige`):** Die Behörde erstattet „nur dann“ Strafanzeige, wenn sich die Person den Maßnahmen nicht unterzieht.
* **Die Verweigerung der Untersuchung nach § 12 Abs 1 führt auch zur Anzeige (`smgUntersuchungVerweigert`).**
* **Kennt die Staatsanwaltschaft den Verdacht schon, wird die Weigerung nur mitgeteilt (`smgStaKenntVerdacht`).**
* **Bei Grund zur Annahme, dass § 35 vorliegt, tritt die Stellungnahme an die Stelle von Anzeige und Mitteilung (`smgStellungnahmeStatt`).**
* **Ein Verdacht nur aus Meldungen nach § 8a Abs 1 oder 4 führt weder zu Anzeige noch zu Stellungnahme (`smgSubstitutionsmeldungSchuetzt`):** Die Mitteilung an eine Staatsanwaltschaft, die den Verdacht schon kennt, nennt § 14 Abs 3 nicht.

**Annahmen:** ‚Grund zur Annahme‘ (§ 35) ist eine Wertung. Ob die Person sich den Maßnahmen unterzieht, ist eine Tatsache; welche Maßnahmen notwendig, zweckmäßig, möglich, zumutbar und nicht aussichtslos sind, folgt aus `SMG/Gesundheit.lean` (§ 11 Abs 1).

## Nicht modelliert

* Das Verfahren der Staatsanwaltschaft und die Rücktrittsvoraussetzungen des § 35 (`SMG/Ruecktritt.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 SMG (Anzeigepflicht der Gesundheitsbehörde) | `smgOhneVerweigerungKeineAnzeige`, `smgUntersuchungVerweigert`, `smgStellungnahmeStatt`, `smgSubstitutionsmeldungSchuetzt`

namespace AustrianLawLean.SMG.Anzeigepflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def heute : Datum := ⟨2026, 12, 23⟩

/-- Sachverhalt bei der Bezirksverwaltungsbehörde. -/
structure Fall where
  /-- Die Person missbraucht Suchtgift und steht im Verdacht einer Straftat nach § 27 Abs 1 oder 2. -/
  verdachtParagraf27Abs1Oder2 : Bool
  /-- Maßnahmenlage nach § 11 Abs 1 (`Gesundheit.pflicht`). -/
  massnahmen : Gesundheit.Lage
  /-- Die Person unterzieht sich den Maßnahmen. -/
  unterziehtSichMassnahmen : Bool
  /-- Die Person unterzieht sich der notwendigen Untersuchung nach § 12 Abs 1 nicht. -/
  verweigertUntersuchung : Bool
  /-- Der Staatsanwaltschaft ist der Verdacht bekannt (Abtretungsbericht, § 13 Abs 2b). -/
  staKenntVerdacht : Bool
  /-- Grund zur Annahme, dass die Voraussetzungen des § 35 vorliegen. -/
  annahmeParagraf35 : Wertung
  /-- Der Verdacht gründet sich ausschließlich auf eine Meldung nach § 8a Abs 1 oder 4. -/
  nurSubstitutionsmeldung : Bool
  deriving DecidableEq, Repr

/-- Was die Behörde zu tun hat. -/
inductive Pflicht where
  /-- § 14 Abs 1 regelt diesen Fall nicht (kein Verdacht nach § 27 Abs 1 oder 2). -/
  | nichtErfasst
  /-- Keine Strafanzeige. -/
  | keine
  | strafanzeige
  /-- Mitteilung der Weigerung an die Staatsanwaltschaft. -/
  | mitteilung
  /-- Stellungnahme nach § 35 Abs 3 Z 2. -/
  | stellungnahme
  /-- Die Wertung zu § 35 entscheidet zwischen Stellungnahme und Anzeige oder Mitteilung. -/
  | offen
  deriving DecidableEq, Repr

/-- Weigerung: eine notwendige Maßnahme oder die notwendige Untersuchung wird nicht wahrgenommen. -/
def weigerung (f : Fall) : Bool :=
  (Gesundheit.pflicht f.massnahmen && !f.unterziehtSichMassnahmen) || f.verweigertUntersuchung

/-- § 14 Abs 1 und 3.

    @key p14/abs1/satz1
    @key p14/abs1/satz2
    @key p14/abs1/satz3
    @key p14/abs1/satz4
    @key p14/abs3 -/
def pflicht (tag : Datum) (f : Fall) : Option Pflicht :=
  let anzeige : Pflicht := if f.staKenntVerdacht then .mitteilung else .strafanzeige
  let ergebnis : Pflicht :=
    if !f.verdachtParagraf27Abs1Oder2 then .nichtErfasst
    else if !weigerung f then .keine
    else match f.annahmeParagraf35 with
      | .ja => .stellungnahme
      | .nein => anzeige
      | .offen => .offen
  -- Abs 3 sperrt Anzeige und Stellungnahme, nicht die Mitteilung; bleibt offen, ob Stellungnahme oder Mitteilung, bleibt offen.
  Geltung.ab Geltung.ab2017 tag
    (if !f.nurSubstitutionsmeldung then ergebnis
     else match ergebnis with
      | .strafanzeige | .stellungnahme => .keine
      | .offen => if f.staKenntVerdacht then .offen else .keine
      | r => r)

/-- Straftaten, deren Berichte die Kriminalpolizei nach § 14 Abs 2 mitzuteilen hat. -/
inductive Delikt where
  | paragraf27
  | paragraf28
  | paragraf28a
  | andere
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Die Kriminalpolizei teilt ihre Berichte an die Staatsanwaltschaft über §§ 27, 28, 28a unverzüglich auf dem Weg
    des § 24a Abs 1 der Gesundheitsbehörde mit.

    @key p14/abs2 -/
def berichtMitteilen (tag : Datum) (d : Delikt) : Option Bool :=
  Geltung.ab Geltung.ab2016 tag (d != .andere)

/-- Ein Fall, in dem eine Maßnahme nötig ist und verweigert wird. -/
def verweigerer : Fall :=
  ⟨true, ⟨true, true, true, false, false⟩, false, false, false, .nein, false⟩

/-- Die Maßnahmenpflicht wird wahrgenommen oder besteht nicht: keine Anzeige. -/
theorem smgOhneVerweigerungKeineAnzeige :
    pflicht heute { verweigerer with unterziehtSichMassnahmen := true } = some .keine
      ∧ pflicht heute { verweigerer with massnahmen := ⟨false, true, true, false, false⟩ } = some .keine
      ∧ pflicht heute verweigerer = some .strafanzeige
      ∧ pflicht heute { verweigerer with verdachtParagraf27Abs1Oder2 := false } = some .nichtErfasst := by decide

/-- Die verweigerte Untersuchung führt zur Anzeige, auch wenn die Maßnahmen wahrgenommen werden. -/
theorem smgUntersuchungVerweigert :
    pflicht heute { verweigerer with unterziehtSichMassnahmen := true, verweigertUntersuchung := true }
      = some .strafanzeige := by decide

/-- Kennt die Staatsanwaltschaft den Verdacht, wird nur mitgeteilt. -/
theorem smgStaKenntVerdacht :
    pflicht heute { verweigerer with staKenntVerdacht := true } = some .mitteilung := by decide

/-- § 35: Stellungnahme statt Anzeige und Mitteilung; offen bleibt offen. -/
theorem smgStellungnahmeStatt :
    pflicht heute { verweigerer with annahmeParagraf35 := .ja } = some .stellungnahme
      ∧ pflicht heute { verweigerer with annahmeParagraf35 := .ja, staKenntVerdacht := true } = some .stellungnahme
      ∧ pflicht heute { verweigerer with annahmeParagraf35 := .offen } = some .offen := by decide

/-- § 14 Abs 3: nur auf Substitutionsmeldungen gestützter Verdacht. -/
theorem smgSubstitutionsmeldungSchuetzt :
    pflicht heute { verweigerer with nurSubstitutionsmeldung := true } = some .keine
      ∧ pflicht heute { verweigerer with nurSubstitutionsmeldung := true, annahmeParagraf35 := .ja } = some .keine
      ∧ pflicht heute { verweigerer with nurSubstitutionsmeldung := true, annahmeParagraf35 := .offen } = some .keine
      ∧ pflicht heute { verweigerer with nurSubstitutionsmeldung := true, staKenntVerdacht := true } = some .mitteilung
      ∧ pflicht heute ⟨true, verweigerer.massnahmen, false, false, true, .offen, true⟩ = some .offen
      ∧ pflicht heute { verweigerer with nurSubstitutionsmeldung := true, unterziehtSichMassnahmen := true } = some .keine
      ∧ pflicht heute { verweigerer with nurSubstitutionsmeldung := true, verdachtParagraf27Abs1Oder2 := false }
        = some .nichtErfasst := by decide

/-- § 14 Abs 2: §§ 27, 28, 28a; andere nicht. -/
theorem smgKriminalpolizeiBerichte :
    [Delikt.paragraf27, .paragraf28, .paragraf28a, .andere].map (berichtMitteilen heute)
      = [some true, some true, some true, some false]
      ∧ berichtMitteilen ⟨2015, 12, 31⟩ .paragraf27 = none ∧ pflicht ⟨2017, 7, 31⟩ verweigerer = none := by decide

/-- Die Meldung der Kriminalpolizei nach § 13 bringt den Abtretungsbericht mit; dann wird nach § 14 Abs 1 Satz 3 nur
    mitgeteilt. -/
theorem smgAbtretungsberichtNurMitteilung :
    Gesundheit.vorgehen { quelle := .kriminalpolizei, eigengebrauchOhneVorteil := true }
        = .mitteilungUndAbtretungsbericht
      ∧ pflicht heute { verweigerer with staKenntVerdacht := true } = some .mitteilung := by decide

end AustrianLawLean.SMG.Anzeigepflicht
