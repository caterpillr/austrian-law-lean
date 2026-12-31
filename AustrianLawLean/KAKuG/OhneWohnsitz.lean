import AustrianLawLean.Grundlagen.Wertung

/-!
# Spital ohne Wohnsitz in Österreich: Aufnahme und tatsächliche Kosten (§ 29 KAKuG)

Fassung: RIS, Krankenanstalten- und Kuranstaltengesetz (Gesetzesnummer `10010285`), geltende Fassung am 28. Dezember 2026. § 29 (`NOR40211931`).

* **Notfall:** Unabweisbare Patienten muss das öffentliche Spital aufnehmen, auch ohne Wohnsitz und ohne Geld.
* **Kein Notfall:** Das Land kann erlauben, die Aufnahme abzulehnen, wenn jemand ohne Wohnsitz in Österreich die Kosten weder bezahlt noch sicherstellt oder wenn sonst Patienten mit Wohnsitz zu lange warten müssten.
* **Tatsächliche Kosten:** Von Ausländern kann das Spital statt der üblichen Gebühr die tatsächlichen Kosten verlangen, wenn das Land es vorsieht. Fünf Gruppen sind geschützt, etwa Versicherte und EWR-Bürger.
* **Private Spitäler:** § 40 nennt § 29 für sie nicht. Das Ergebnis ist dort `offen`.
* **Grundsatzgesetz:** Der Bund gibt hier nur die Grundsätze vor. Was im Einzelfall gilt, steht im Krankenanstaltengesetz des Landes.
* **Seit wann:** § 29 gilt in dieser Fassung seit 16. Jänner 2019. Frühere Zeiten sind nicht geprüft.

Unabweisbar ist, wessen Zustand wegen Lebensgefahr oder Gefahr einer schweren Gesundheitsschädigung sofortige Behandlung im Spital braucht, wer unmittelbar vor einer Geburt steht oder wen eine Behörde einweist (§ 22 Abs 4, `KAKuG/Aufnahme.lean`).

## Rechtsprechung

Gesucht am 28. Dezember 2026: Rechtssätze von VwGH, OGH und VfGH zu `KAKuG §29` (keine Treffer), dazu Entscheidungstexte im Volltext.

* **OGH 4. 3. 2010, 2 Ob 178/09d:** Das Spital kann von Patienten Vorschüsse verlangen und damit Problemen beim Eintreiben im Ausland vorbeugen. Der OGH verweist dafür auf § 29.

## Zweifel

* **Asyl nach heutigem Recht:** Abs 2 Z 2 nennt noch das Asylgesetz 1997. Es ist seit 1. Jänner 2006 außer Kraft (§ 73 Abs 2 Asylgesetz 2005). Ob Z 2 auch für Asyl nach dem Asylgesetz 2005 gilt, ist `offen`. Wer krankenversichert ist, fällt ohnehin unter Z 3.
* **Notfall im Ausland:** Abs 2 Z 1 schützt nur, wenn der Notfall im Inland eingetreten ist. Aufgenommen werden muss der Patient trotzdem.
* **Schweiz:** Sie gehört nicht zum EWR. Ob andere Abkommen Schweizer gleichstellen, ist nicht geprüft.
* **Ablehnung zum Schutz der Versorgung (Abs 1a):** Das Modell liest sie so, dass sie nur Personen ohne Wohnsitz im Bundesgebiet trifft, auch wenn sie zahlen.

## Nicht modelliert

* @nicht-modelliert 10010285/p29/abs1b: Verrechnung bei geplanter Behandlung nach der Richtlinie 2011/24/EU, reine Ermächtigung an das Land.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 29 KAKuG: Aufnahme ohne Wohnsitz in Österreich, tatsächliche Behandlungskosten für Ausländer | `notfall_immer_aufnehmen`, `ablehnen_ohne_wohnsitz`, `tatsaechliche_kosten`

namespace AustrianLawLean.KAKuG.OhneWohnsitz

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Was das Landesgesetz vorsieht. -/
structure Land where
  /-- Ohne Bezahlung oder Sicherstellung nur Unabweisbare aufnehmen (Abs 1). -/
  nurNotfaelleOhneSicherstellung : Bool
  /-- Ablehnung, wenn sonst Patienten mit Wohnsitz zu lange warten müssten (Abs 1a). -/
  versorgungSchuetzen : Bool
  deriving DecidableEq, Repr

/-- Wer ins Spital will. -/
structure Patient where
  /-- Das Spital ist ein öffentliches. -/
  oeffentlichesSpital : Bool
  /-- Wohnsitz in Österreich. -/
  wohnsitz : Bool
  /-- Die voraussichtlichen Kosten sind bezahlt oder sichergestellt. -/
  kostenGesichert : Bool
  /-- Unabweisbar nach § 22 Abs 4. -/
  unabweisbar : Bool
  deriving DecidableEq, Repr

/-- Was § 29 für die Aufnahme ergibt. -/
inductive Aufnahme where
  /-- Das Spital muss aufnehmen (§ 22 Abs 2 und 4). -/
  | muss
  | darfAblehnen
  /-- § 29 gibt keinen Grund zur Ablehnung. Es gelten die allgemeinen Regeln des § 22. -/
  | keinGrundZurAblehnung
  /-- Es hängt an einer offenen Wertung, oder das Spital ist privat. -/
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 1 und 1a: Darf das Spital die Aufnahme ablehnen? `versorgungGefaehrdet`: Durch die Aufnahme könnte es Patienten mit Wohnsitz in Österreich nicht mehr in angemessener Zeit versorgen.
    * @key 10010285/p29/abs1
    * @key 10010285/p29/abs1a -/
def aufnahme (l : Land) (versorgungGefaehrdet : Wertung) (p : Patient) : Aufnahme :=
  if !p.oeffentlichesSpital then .offen
  else if p.unabweisbar then .muss
  else if p.wohnsitz then .keinGrundZurAblehnung
  else match oder (ofBool (l.nurNotfaelleOhneSicherstellung && !p.kostenGesichert)) (und (ofBool l.versorgungSchuetzen) versorgungGefaehrdet) with
    | .ja => .darfAblehnen
    | .nein => .keinGrundZurAblehnung
    | .offen => .offen

/-- **Notfall:** Unabweisbare muss das öffentliche Spital aufnehmen, egal ob sie hier wohnen oder zahlen können. -/
theorem notfall_immer_aufnehmen (l : Land) (w : Wertung) (wohnsitz gesichert : Bool) :
    aufnahme l w ⟨true, wohnsitz, gesichert, true⟩ = .muss := rfl

/-- **Ohne Wohnsitz und ohne Sicherheit:** Das Spital darf ablehnen, wenn das Land es erlaubt. Auch wer zahlt, kann abgelehnt werden, wenn sonst die Versorgung leidet. Mit Wohnsitz in Österreich gibt § 29 keinen Grund. -/
theorem ablehnen_ohne_wohnsitz :
    aufnahme ⟨true, false⟩ .nein ⟨true, false, false, false⟩ = .darfAblehnen ∧ aufnahme ⟨true, false⟩ .nein ⟨true, false, true, false⟩ = .keinGrundZurAblehnung ∧ aufnahme ⟨false, false⟩ .ja ⟨true, false, false, false⟩ = .keinGrundZurAblehnung ∧
    aufnahme ⟨false, true⟩ .ja ⟨true, false, true, false⟩ = .darfAblehnen ∧ aufnahme ⟨false, true⟩ .nein ⟨true, false, true, false⟩ = .keinGrundZurAblehnung ∧ aufnahme ⟨false, true⟩ .offen ⟨true, false, true, false⟩ = .offen ∧
    aufnahme ⟨true, true⟩ .ja ⟨true, true, false, false⟩ = .keinGrundZurAblehnung ∧ aufnahme ⟨true, true⟩ .ja ⟨false, false, false, true⟩ = .offen := by decide

/-- Umstand, der vor den tatsächlichen Kosten schützen kann (Abs 2 Z 1 bis 5). -/
inductive Schutz where
  /-- Unabweisbarer Fall. `imInland`: Er ist in Österreich eingetreten. -/
  | notfall (imInland : Bool)
  /-- Asyl oder vorläufige Aufenthaltsberechtigung als Asylwerber. `nachGesetz1997`: nach dem Asylgesetz 1997. -/
  | asyl (nachGesetz1997 : Bool)
  /-- In Österreich gesetzlich krankenversichert, als Pflichtversicherter, mit eigenen Beiträgen oder als Angehöriger. -/
  | krankenversichert
  /-- Durch Abkommen oder EU-Recht einem österreichischen Träger zugeordnet, der die Behandlung gewährt. -/
  | zwischenstaatlich
  | ewrBuerger
  deriving DecidableEq, Repr

/-- Schützt dieser Umstand? -/
def Schutz.greift : Schutz → Wertung
  | .notfall imInland => ofBool imInland
  | .asyl nachGesetz1997 => if nachGesetz1997 then .ja else .offen
  | .krankenversichert | .zwischenstaatlich | .ewrBuerger => .ja

/-- § 29 Abs 2: Darf das Spital statt der üblichen Gebühr die tatsächlichen Behandlungskosten verlangen? `landSiehtVor`: Landesgesetz und Landesregierung haben es vorgesehen. `fremd`: Der Patient ist kein österreichischer Staatsbürger. Ohne diese Grundlage darf das Spital kein anderes Entgelt verlangen (§ 27 Abs 5). Für private Spitäler ist es `offen`.
    * @key 10010285/p29/abs2/satz1
    * @key 10010285/p29/abs2/satz2
    * @key 10010285/p29/abs2/z1
    * @key 10010285/p29/abs2/z2
    * @key 10010285/p29/abs2/z3
    * @key 10010285/p29/abs2/z4
    * @key 10010285/p29/abs2/z5 -/
def tatsaechlicheKosten (oeffentlich landSiehtVor fremd : Bool) (umstaende : List Schutz) : Wertung :=
  if oeffentlich then und (ofBool (landSiehtVor && fremd)) (nicht (umstaende.foldr (fun s w => oder s.greift w) .nein)) else .offen

/-- **Tatsächliche Kosten:** Möglich sind sie bei Ausländern ohne Schutz. Jeder der geschützten Umstände schließt sie aus, ein Notfall im Ausland aber nicht. -/
theorem tatsaechliche_kosten :
    tatsaechlicheKosten true true true [] = .ja ∧ tatsaechlicheKosten true false true [] = .nein ∧ tatsaechlicheKosten true true false [] = .nein ∧
    [Schutz.notfall true, .asyl true, .krankenversichert, .zwischenstaatlich, .ewrBuerger].all (fun s => tatsaechlicheKosten true true true [s] == .nein && tatsaechlicheKosten true true true [.notfall false, s] == .nein) = true ∧
    tatsaechlicheKosten true true true [.notfall false] = .ja ∧ tatsaechlicheKosten true true true [.asyl false] = .offen ∧ tatsaechlicheKosten true true true [.asyl false, .krankenversichert] = .nein ∧ tatsaechlicheKosten false true true [] = .offen := by decide

end AustrianLawLean.KAKuG.OhneWohnsitz
